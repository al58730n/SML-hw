(* Slide 19 - Factorial *)

fun factorial(x) = if x=0 then 1
    else x*factorial(x-1);

(* factorial *)
(* Test 1 *)
factorial(5);
(* Test 2 *)
factorial(10);
(* Test 3 *)
factorial(0);
