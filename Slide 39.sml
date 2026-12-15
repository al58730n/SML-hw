(* Slide 39 - Pattern matching factorial *)

fun fact(0) = 1
| fact(n) = n*fact(n-1);

(* fact *)
(* Test 1 *)
fact(0);
(* Test 2 *)
fact(5);
(* Test 3 *)
fact(7);
