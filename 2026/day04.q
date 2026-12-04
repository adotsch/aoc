i:read0`04.txt
fn:{[x;n] all 2>count each distinct each flip[-1_n cut x,n#"?"]except'"?"}
f:{1+first where fn[x]'[1+til count x]}
sum f each i                //part 1
(not fn[raze i]@){x+1}/1    //part 2
