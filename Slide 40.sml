(* Slide 40 - Equality-restricted reverse *)
(* Only the working reverse definition is included. The agreed exception reverse1 is omitted: its body calls reverse rather than reverse1 and cannot support the intended real-list example. *)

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
