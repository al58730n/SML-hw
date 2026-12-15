(* Slide 32 - Empty concatenation and append *)
(* The slide notes a possible value-restriction warning on concat([],[]). *)

fun concat(x,y) = if x=[] then y
    else hd(x)::concat(tl(x),y);

(* concat *)
(* Test 1 *)
concat([],[]);
(* Test 2 *)
concat([],[4]);
(* Test 3 *)
concat([4],[]);

(* Append @ *)
(* Test 1 *)
[1,2] @ [3];
(* Test 2 *)
[] @ [4];
(* Test 3 *)
[4] @ [];
