i:read0`07.txt
//part 1
c:{ssr/[x;("+";" is at ";" is between ";" and ";" is ";" from ");("";":";":div[;2]";"+";":(";")+")]}
{@[get;;{}]'[c'[i]];system"v"}/[];SHOVEL
//part 2
eq:{
  x:" " vs ssr[x;"+";""];
  sym:`$; fs:{"f"$get x};
  :[x;
    (a:sym;"is";"at";v:fs);                  (enlist[a]!enlist[1f];v);  //      a = v
    (a:sym;"is";v:fs;"from";b:sym);          ((a;b)!1 -1f;v);           //    a-b = v
    (a:sym;"is";"between";b:sym;"and";c:sym);((a;b;c)!2 -1 -1f;0 0f);   // 2a-b-c = 0
                                             ()
  ]
 }
(a;b):flip eq'[i];
k:key raze a
A:get'[(k!count[k]#0f),/:a]               //we need to solve b ~ A mmu v, see below
v:flip[A] mmu inv[A mmu flip[A]] mmu b
(k!v)`X

/
                                     b ~ A mmu v                   / substiture flip[A] mmu y ~ v
                                     b ~ A mmu flip[A] mmu y       / inv[A mmu flip[A]] mmu both sides
              inv[A mmu flip[A]] mmu b ~ y                         / flip[A] mmu            both sides
  flip[A] mmu inv[A mmu flip[A]] mmu b ~ flip[A] mmu y ~ v 
\