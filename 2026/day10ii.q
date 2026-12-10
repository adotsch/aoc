\l day10.q
//part 2: BFS over the joint state (the position of every robot), one broadcast instruction per step
dt:{[m;p] w:count m 0; v:f[m;p]; @[count[raze m]#0W;sum(1,w)*flip key v;:;value v]} //BFS distance from p, as a flat vector over the map
bfs:{[m;K;G]    //fewest instructions to get robots G home, keeping at most K states per step (inspired by part 1's f)
    r:raze m; c:til count r;
    nb:{[r;c;d] ?["#"=r c+d;c;c+d]}[r;c] each -1 1,(neg w),w:count m 0; //cell after moving L,R,U,D (blocked: stay)
    t:(where r="S") G; D:min dt[m]'[loc[m;"S"] G];                      //their shelters, and every cell's distance to its own shelter
    q:enlist(where r="@") G; v:(`g#q)!1#0; n:0;
    while[not t in q;
        n+:1;
        q:distinct[raze nb[;q]] except key v;                           //all moves of all states, keep the new ones
        if[K<count q; q:K#q iasc max each D q];                         //keep the K states closest to home
        v[q]:n
    ];
    n
 }
g:4                                                                     //robots per group for the bounds (more: tighter but slower)
kg:{c where g=count each c:where each (x#2) vs/: til prd x#2}           //all g-robot groups of x robots
r:{n:sum"@"=raze x;
  r:$[n<=g; 
        bfs[x;0W;til n];                                                //exact
        [(r1;r2):(max bfs[x;0W]'[kg n];bfs[x;10000;til n]);             //lower..upper bound
            r1+til 1+r2-r1
        ]
  ];
  -1 "map ",string[i?x],": ",.Q.s1 r; :r
 } each i;
-1"Part 2 candidates: ",.Q.s1 {raze x*/:y}/[r];                         //the solution is a guess ¯\_(ツ)_/¯
