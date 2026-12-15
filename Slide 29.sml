(* Slide 29 - Concatenation examples *)
(* The function definition comes from slide 31 so this file runs independently. *)

fun concat(x,y) = if x=[] then y
    else hd(x)::concat(tl(x),y);

(* concat *)
(* Test 1 *)
concat([1,2],[3]);
(* Test 2 *)
concat([],[1,2]);
(* Test 3 *)
concat([1,2],[]);
