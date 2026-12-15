(* Slide 42 - Apply with double *)
(* Definitions are copied from slides 17 and 41 so the example is independent. *)

fun apply(f,L) =
    if (L=[]) then []
    else f(hd(L))::(apply(f,tl(L)));

fun double(x) = 2*x;

(* apply with double *)
(* Test 1 *)
apply(double,[1,3,5,7]);
(* Test 2 *)
apply(double,[0,~2]);
(* Test 3 *)
apply(double,[]);
