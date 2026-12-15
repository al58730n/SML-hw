(* Slide 41 - Higher-order apply *)

fun apply(f,L) =
    if (L=[]) then []
    else f(hd(L))::(apply(f,tl(L)));

fun square(x) = (x:int)*x;

(* square *)
(* Test 1 *)
square(2);
(* Test 2 *)
square(0);
(* Test 3 *)
square(~3);

(* apply with square *)
(* Test 1 *)
apply(square,[2,3,4]);
(* Test 2 *)
apply(square,[0,~2]);
(* Test 3 *)
apply(square,[]);
