(seed;start:"J"$;len:"J"$):last'[" "vs'read0`08.txt]
//part 1
len # (start-1) _ x:first {(start+len)>count x 0}{[(s;n)](s,reverse n#(n-1)_s;n+1)}/(seed;1)
//part 2
f:{n:floor 0.5+sqrt 0.25+2*x-8;n+6+div[n*n+1;2]-x}/[7<;]    //working out the seed index backwards
seed f'[100000000000000+-1+start+til len]

/
if index x is added in round n:

     8+(n-1)*n/2 <= x < 8+n*(n+1)/2
        n^2-n <= 2*(x-8) < n^2+n
 n^2-n+0.25 <= 2*(x-8)+0.25 < n^2+n+0.25
  (n-0.5)^2 <= 2*(x-8)+0.25 < (n+0.5)^2
    n-0.5 <= sqrt(2*(x-8)+0.25) < n+0.5
       n <= sqrt(2*(x-8)+0.25)+0.5 < n+1
       n = floor(sqrt(2*(x-8)+0.25)+0.5)