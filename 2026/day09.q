w:count first i:read0`09.txt
i:(i,'"#"),enlist(w+1)#"#"
s:"-|F7LJ"
can_: ".-|F7LJ#"!(s;"";"";"";"";"";"";"")
can_l:".-|F7LJ#"!(s;"-FL";"|7J";"|7J";"-FL";"|7J";"-FL";"|7J")
can_r:".-|F7LJ#"!(s;"-7J";"|FL";"-7J";"|FL";"-7J";"|FL";"|FL")
can_u:".-|F7LJ#"!(s;"-LJ";"|F7";"-LJ";"-LJ";"|F7";"|F7";"-LJ")
can_d:".-|F7LJ#"!(s;"-F7";"|LJ";"|LJ";"|LJ";"-F7";"-F7";"-F7")
cant_l: s except/: can_l
cant_r: s except/: can_r
cant_u: s except/: can_u
cant_d: s except/: can_d
u:{-1 rotate x}
d:{ 1 rotate x}
l:{-1 rotate'x}
r:{ 1 rotate'x}
can:{can_[x] inter'' can_d[u x] inter'' can_u[d x] inter'' can_l[r x] inter'' can_r[l x]}
cant:{cant_d[u x] union'' cant_u[d x] union'' cant_l[r x] union'' cant_r[l x]}
merge:{$[1=count y;y 0;x]}
iter:{x merge'' can[x] except'' cant[x]}
time:{sum sum 0^("|-F7LJ"!2 3 5 7 11 13)[x]*1+til[count x]+/:\:1000*til count x 0}
time iter/[i]   //part 1