W:1+count first i:read0`09.txt
i:(i,'"#"),enlist W#"#"
s:"-|F7LJ"
can_: ".-|F7LJ#"!enlist[s],(1#'s),enlist""
can_l:".-|F7LJ#"!(s;"-FL";"|7J";"|7J";"-FL";"|7J";"-FL";"|7J")
can_r:".-|F7LJ#"!(s;"-7J";"|FL";"-7J";"|FL";"-7J";"|FL";"|FL")
can_u:".-|F7LJ#"!(s;"-LJ";"|F7";"-LJ";"-LJ";"|F7";"|F7";"-LJ")
can_d:".-|F7LJ#"!(s;"-F7";"|LJ";"|LJ";"|LJ";"-F7";"-F7";"-F7")
(u;d;l;r):{-1 rotate x},{ 1 rotate x},{-1 rotate'x},{ 1 rotate'x}
can:{can_[x] inter'' can_d[u x] inter'' can_u[d x] inter'' can_l[r x] inter'' can_r[l x]}
merge:{$[1=count y;y 0;x]}
iter:{x merge'' can x}
cs:"-|F7LJ"!3 2 5 7 11 13
time:{sum sum 0^cs[x]*1+til[count x]+/:\:1000*til count x 0}
time p:iter/[i]   //part 1

//part 2: breadth-first search over the trace cells in reading order, no backtracking:
//all partial solutions advance together, one cell per step, and a wrong choice simply drops out later.
//a partial solution is summed up by its state: the open path ends on the scan line, each giving
//the slot of its path's other end (-1: none); slot c<W: a path going down out of column c,
//slot W: a path going right into the next cell. the rest of the search depends only on the state.
b:raze p; a:raze can p                                                //part 1 board, flat, and the shapes each cell can take
cn:"-|F7LJ"!"ULDR" in/: ("LR";"UD";"DR";"DL";"UR";"UL")               //sides (up, left, down, right) each tile connects to
mv:{[f;c;x] e:(x c;x W;c;W) where f; @[x;c,W,e;:;-1 -1,reverse e]}    //tile using sides f in column c: clear slots c,W, join its two ends
K:enlist(W+1)#-1; T:1#0                                               //the search frontier: all live states, and the print time so far of each
ix:where b<>"#"                                                       //the trace cells
tile:{[K;T;k;t]                                                       //expand every state by tile t at cell k; keep those it fits
  c:k mod W; A:K[;c]; f:cn t;
  sl:where ((A>=0)=f 0)&((K[;W]>=0)=f 1)&(A<>W)|k=last ix;            //takes exactly the paths from above/left; a loop closes only at the end
  (mv[f;c]'[K sl]; T[sl]+cs[t]*1+(k div W)+1000*c)
 }
(K;T):{[(K;T);k]                                                      //one breadth-first step: the frontier after trace cell k
  (K;T):raze'[flip tile[K;T;k]'[a k]];                                //every state with every shape cell k can take
  $[b[k] in ".J"; [d:distinct K; (d;T K?d)]; (K;T)]                   //merge equal states (only . and J can make them)
 }/[(K;T);ix];
T 0   //part 2
