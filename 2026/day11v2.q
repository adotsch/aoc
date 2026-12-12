i:2_'" "vs'read0`11.txt
e:{:[x; (a;op;b); "acc:",a,op,b; (a;op;b;"if";"acc";rel;c); "acc:?[acc",rel,c,";",a,op,b,";acc]"; "::"]} each i
P:{acc::x; get each e; acc}
//part 1
P 2026
//part 2: grid finer than the smallest gap + binary search for each edge
H:{2026=P x}
B:1+2026+sum abs {get first x[0 2] except enlist"acc"} each i  // P(x)=2026 needs |x|<B
d:reverse prds 1,22#2                                          // 2^22 .. 1; grid step 2^23 < smallest gap
x:neg[B]+(2*d 0)*til 2+B div d 0
h:raze H each 1000000 cut x
c:where 1_differ h                                             // an edge between x c and x c+1
b:{[hl;l;d] l+d*hl=H l+d}[h c]/[x c;d]                         // binary search: last point before each edge
sum b*-1+2*h c                                                 // sum of ends - sum of starts + count
