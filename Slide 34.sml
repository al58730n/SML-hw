(* Slide 34 - Double all *)

fun doubleall(L) =
    if L=[] then []
    else (2*hd(L))::doubleall(tl(L));

(* doubleall *)
(* Test 1 *)
doubleall[1,3,5,7];
(* Test 2 *)
doubleall[0,~2,4];
(* Test 3 *)
doubleall[];
