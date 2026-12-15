(* Slide 31 - Concatenate *)

fun concat(x,y) = if x=[] then y
    else hd(x)::concat(tl(x),y);

(* concat *)
(* Test 1 *)
concat([1,2],[3,4,5]);
(* Test 2 *)
concat([],[1,2]);
(* Test 3 *)
concat([1,2],[]);
