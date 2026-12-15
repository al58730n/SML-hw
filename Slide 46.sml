(* Slide 46 - Natural number addition and multiplication *)

datatype Nat = Zero | Suc of Nat;

fun plus n Zero = n
| plus n (Suc(p)) = Suc(plus n p);

fun times n Zero = Zero
| times n (Suc(p)) = plus (times n p) n;

(* plus *)
(* Test 1 *)
plus (Suc(Zero)) (Suc(Zero));
(* Test 2 *)
plus (Suc(Zero)) Zero;
(* Test 3 *)
plus (Suc(Suc(Zero))) (Suc(Zero));

(* times *)
(* Test 1 *)
times (Suc(Zero)) (Suc(Zero));
(* Test 2 *)
times (Suc(Suc(Zero))) Zero;
(* Test 3 *)
times (Suc(Suc(Zero))) (Suc(Suc(Zero)));
