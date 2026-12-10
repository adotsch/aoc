i:{1_'(where ""~/:x) _ x}enlist[""],read0`10.txt
loc:{[m;c] w:count m 0; (mod[;w];div[;w])@\:/:where raze[m]=c}   //(x;y) of every c in map m
moves:{[m;x;y]
    r:();
    if["#"<>m[y;x-1];r,:enlist(x-1;y)];
    if["#"<>m[y;x+1];r,:enlist(x+1;y)];
    if["#"<>m[y-1;x];r,:enlist(x;y-1)];
    if["#"<>m[y+1;x];r,:enlist(x;y+1)];
    r
 }
f:{[m;s]                            //BFS from s: distance to every reachable cell
    v:(`g#enlist s)!1#0;
    q:enlist s;
    n:0;
    while[count q;
        n+:1;
        q:distinct[raze .[moves m] peach q] except key v;
        v[q]:n;
    ];
    v
 }
d:{f[x]'[loc[x;"@"]]@'loc[x;"S"]}       //distance of the k-th robot to the k-th shelter
prd sum each d each i                   //part 1
