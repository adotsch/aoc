i:read0`04.txt
fn:{[x;n] all 2>count each distinct each flip[-1_n cut x,n#"?"]except'"?"}
f:{(not fn[x]@)(1+)/1}
sum f each i    //part 1
f raze i        //part 2
