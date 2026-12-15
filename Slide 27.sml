(* Slide 27 - Types of head and tail *)
(* The two original function-value expressions display their inferred types; three calls to each function demonstrate their behavior. *)

hd;
tl;

(* hd *)
(* Test 1 *)
hd[1,2,3];
(* Test 2 *)
hd[[1,2],[3]];
(* Test 3 *)
hd[7];

(* tl *)
(* Test 1 *)
tl[1,2,3];
(* Test 2 *)
tl[[1,2],[3]];
(* Test 3 *)
tl[7];
