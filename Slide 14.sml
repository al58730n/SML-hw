(* Slide 14 - Arithmetic and Boolean operations *)
(* The slide uses sqrt without a qualifier; val sqrt = Math.sqrt provides the standard Basis Library binding. Disjunction is mentioned on the slide; its tests were added. *)

val sqrt = Math.sqrt;

(* Addition *)
(* Test 1 *)
3+2;
(* Test 2 *)
8+4;
(* Test 3 *)
0+0;

(* Square root *)
(* Test 1 *)
sqrt(2.0);
(* Test 2 *)
sqrt(9.0);
(* Test 3 *)
sqrt(0.0);

(* Negation *)
(* Test 1 *)
not(true);
(* Test 2 *)
not(false);
(* Test 3 *)
not(3=3);

(* Conjunction *)
(* Test 1 *)
true andalso false;
(* Test 2 *)
true andalso true;
(* Test 3 *)
false andalso true;

(* Disjunction *)
(* Test 1 *)
true orelse false;
(* Test 2 *)
false orelse false;
(* Test 3 *)
false orelse true;
