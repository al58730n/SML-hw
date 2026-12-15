(* Slide 18 - Maximum *)

fun max(x:int,y:int,z:int) =
    if ((x>y) andalso (x>z)) then x
    else (if (y>z) then y else z);

(* max *)
(* Test 1 *)
max(3,2,2);
(* Test 2 *)
max(2,9,5);
(* Test 3 *)
max(2,5,9);
