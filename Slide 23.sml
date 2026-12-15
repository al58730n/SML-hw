(* Slide 23 - Tuple selection *)
(* The intentional error #4(t3) is omitted. *)

val t1 = (1,2,3);
val t2 = (4,(5.0,6));
val t3 = (7,8.0,"nine");

(* Tuple selectors *)
(* Test 1 *)
#1(t1);
(* Test 2 *)
#2(#2(t2));
(* Test 3 *)
#3(t3);

(* Additional selector examples *)
(* Test 1 *)
#1(t2);
(* Test 2 *)
#2(t2);
(* Test 3 *)
#2(t1);
