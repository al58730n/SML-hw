(* Slide 43 - Exponentiation and higher-order apply *)
(* The agreed exception exp1 is omitted: exp1 x y-1 needs parentheses around y-1. The apply example is retained from this slide. *)

fun apply(f,L) =
    if (L=[]) then []
    else f(hd(L))::(apply(f,tl(L)));

fun square(x) = (x:int)*x;

fun exp(x,0) = 1
| exp(x,y) = x * exp(x,y-1);

(* apply with square *)
(* Test 1 *)
apply(square,[2,3,4]);
(* Test 2 *)
apply(square,[0,~2]);
(* Test 3 *)
apply(square,[]);

(* exp *)
(* Test 1 *)
exp(2,3);
(* Test 2 *)
exp(3,2);
(* Test 3 *)
exp(5,0);
