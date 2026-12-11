i:2_'" "vs'read0`11.txt
//part 1
f:{get:[x;
    (a;op;b);                   "acc:",a,op,b;
    (a;op;b;"if";"acc";rel;c);  "if[acc",rel,c,";acc:",a,op,b,"]";
    ""]
 }
acc:2026; f each i; acc
//part 2: pre-image of 2026 as disjoint (lo;hi) intervals, walking the program backwards
clip:{[s;lo;hi] s:(lo|s[;0]),'hi&s[;1]; s where s[;0]<=s[;1]}
merge:{s:x iasc x[;0]; b:1b,1_ s[;0]>1+prev s[;1]; s[where b;0],'s[where 1_b,1b;1]}
iff:{[s;p;rel;c] t:$["<"=rel 0;(-0W;c-1;c;0W);(c+1;0W;-0W;c)]; merge clip[p;t 0;t 1],clip[s;t 2;t 3]}
S:1 2#2026
g:{:[x;
    ("acc";pl;b);                   S::S-get b;
    (a;mi;"acc");                   S::get[a]-S[;1 0];
    ("acc";pl;b;"if";"acc";rel;c);  S::iff[S;S-get b;rel;get c];
    (a;mi;"acc";"if";"acc";rel;c);  S::iff[S;get[a]-S[;1 0];rel;get c];
    ()]
 }
g each reverse i; sum 1+S[;1]-S[;0]
