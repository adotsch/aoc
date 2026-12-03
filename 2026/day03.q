(w;h):(count I 0;count I:"#"=read0`03.txt)
//Part 1
sy:{((0-x)_y)&x _ y}
f:{[M;s] sum sum sy[s] flip sy[s]M}
sum f[I]'[1_til h&w]
//Part 2
rot:{reverse flip x}
dr:{x _'y _ z}
sh:{[sx;sy;M] dr[0-sx;0-sy;M]&dr[sx;sy;M]}
g:{[M;sx;sy] s:sh[sx;sy]; sum sum s rot s M}
sum raze raze g[I]'[1_til w]':[til h]