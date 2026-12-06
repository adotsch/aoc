i:read0`06.txt  //The input can be converted to Graphviz format with a little massaging
`:06_v1.gv 0: enlist g:raze "graph G {",{ssr/[x;",-";(" ";"--{")],"};"}'[i],"}"
system"dot -Tpng -Kneato -o06_v1.png 06_v1.gv";
-1"# Part 1: find the number in the middle on 06_v1.png";
`:06_v2.gv 0: (9#g;"1 [label=\"47,30\",style=filled];";"2 [label=\"29,59\",style=filled];";"3 [label=\"56,35\",style=filled];";"2026 [color=red,style=filled];";9_g)
system"dot -Tpng -Kneato -o06_v2.png 06_v2.gv";
-1"# Part 2: work out the coordinates of node '2026' on 06_v2.png";