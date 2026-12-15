(* Slide 35 - Reverse a list *)

fun reverse(L) =
    if L = nil then nil
    else reverse(tl(L)) @ [hd(L)];

(* reverse *)
(* Test 1 *)
reverse [1,2,3];
(* Test 2 *)
reverse nil;
(* Test 3 *)
reverse [5,10,15,20];
