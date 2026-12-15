(* Slide 47 - Natural number conversions *)

datatype Nat = Zero | Suc of Nat;

fun natint Zero = 0
| natint (Suc(n)) = natint(n) + 1;

fun intnat 0 = Zero
| intnat n = Suc(intnat(n-1));

(* natint *)
(* Test 1 *)
natint(Suc(Suc(Suc(Zero))));
(* Test 2 *)
natint(Zero);
(* Test 3 *)
natint(Suc(Zero));

(* intnat *)
(* Test 1 *)
intnat(3);
(* Test 2 *)
intnat(0);
(* Test 3 *)
intnat(2);
