(w;h):(count I 0;count I:"#"=read0`03.txt)
//Part 1
sy:{[s;M] neg[s]_M&s rotate M}
f:{[M;s] sum sum sy[s] flip sy[s]M}
sum f[I]'[1_til h&w]
//Part 2
rot:{reverse flip x}
sh:{[sx;sy;M] neg[sx]_'neg[sy]_M&sx rotate'sy rotate M}
g:{[M;sx;sy] s:sh[sx;sy]; sum sum s rot s M}
sum raze raze g[I]'[1_til w]':[til h]