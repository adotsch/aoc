//i:read0`05.txt     //I just manually rewritten them as lambdas or projections
i:div[;3],{7+10*x},(9*),{x:string x;"J"$@[x;where"0"=x;:;"1"]},{9+10*x},(6*),div[;10],{x:string x;"J"$@[x;where"1"=x;:;"9"]},{10 sv 8 vs x}
i3:raze cross\[3#enlist i]
sum distinct {y x}/[0;]'[i3]                            //part 1
sum {distinct raze i {$[9999<r:x y;y;r]}\:/: x}/[1#0]   //part 2