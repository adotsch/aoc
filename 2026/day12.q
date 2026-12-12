N:19;
i:.[!]flip{(x[0;6];(x 2+til N;x 3+N+til N))}@'(5+2*N) cut read0`12.txt
moves:{[m;(x;y)]
    r:();
    if[m[y;x-1]=".";r,:enlist(x-1;y)];
    if[m[y;x+1]=".";r,:enlist(x+1;y)];
    if[m[y-1;x]=".";r,:enlist(x;y-1)];
    if[m[y+1;x]=".";r,:enlist(x;y+1)];
    r
 }
bfs:{[m;s]    //BFS from s: distance to every reachable cell
    v:(`g#enlist s)!1#0;
    q:enlist s;
    n:0;
    while[count q;
        n+:1;
        q:distinct[raze moves[m]'[q]] except key v;
        v[q]:n;
    ];
    v
 }
fl:{raze(((,')/)')x}
e:raze(div[N,0;2];div[0,N;2])+/:div[0,N;2]      //(^)N (<)W (>)E (v)S   mundane exits
INF:100000000000000000                          // > answer, INF+INF still fits in a long
D: INF ^ {bfs[i[x;1]]'[e][;e]}'[{x!x}key i]     //distance between mundane exits
D[" "]:4 4#INF
xy:til[N] cross til[N-1]
c:{sum(4*x;4*N*y;"nwes"?z)};
dij:{[m;s]                                      //Dijkstra from s: distance to every node
    d:@[count[m]#INF;s;:;0]; u:count[m]#1b;
    while[INF>v:min w:?[u;d;INF]; u[k:w?v]:0b; d&:v+m k];
    d
 }
f:{
    m:{(2#count x)#raze x,\:count[x]#" "}raze i[x;0];
    m:fl D m;
    m:{[m;(x;y)]
        m[c[x;y;"s"];c[x;y+1;"n"]]:m[c[x;y+1;"n"];c[x;y;"s"]]:1;   //south connects to north below
        m[c[y;x;"e"];c[y+1;x;"w"]]:m[c[y+1;x;"w"];c[y;x;"e"]]:1;   //east connect to west to the right
        m
    }/[m;xy];
    t:c ./: e,'"nwes";              //the middle exits of the edges, N W E S
    INF&dij[m]'[t][;t]              //4x4 distances between them
 }
do[9;D:D,f'[{x!x} -1_key D]]        //1st pass: the map before any expansion, then 8 expansions
D["T"][1;2]                         //W <-> E

/
..N..
.....
W...E
.....
..S..