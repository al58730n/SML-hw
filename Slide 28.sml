(* Slide 28 - Cons and list equality *)
(* The intentional type error [1]::[2,3] is omitted. *)

(* Cons *)
(* Test 1 *)
5::[];
(* Test 2 *)
1::[2,3];
(* Test 3 *)
[1,2]::[[3],[4,5,6,7]];

(* Equality *)
(* Test 1 *)
[1,2,3]=[1,2,3];
(* Test 2 *)
[1,2]=[2,1];
(* Test 3 *)
tl[1] = [];
