i:read0`07.txt
//part 1
c:{ssr/[x;("+";" is at ";" is between ";" and ";" is ";" from ");("";":";":div[;2]";"+";":(";")+")]}
{@[get;;{}]'[c'[i]];system"v"}/[];SHOVEL
//part 2
eq:{
  x:ssr[x;"+";""];
  $[x like "* is at *";
      [(a:`$;v:get):" is at "vs x;(enlist[a]!enlist[1f];"f"$v)];                  //      a = v
    x like "* from *";
      [((a:`$;v:get):" is "vs;b:`$):" from "vs x;((a;b)!1 -1f;"f"$v)];            //    a-b = v
      [(a:`$;(b:`$;c:`$):" and "vs):" is between "vs x;((a;b;c)!2 -1 -1f;0 0f)]   // 2a-b-c = 0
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