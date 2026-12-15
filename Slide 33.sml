(* Slide 33 - List length *)

fun length(L) =
    if (L=nil) then 0
    else 1+length(tl(L));

(* length *)
(* Test 1 *)
length[1,2,3];
(* Test 2 *)
length[[5],[4],[3],[2,1]];
(* Test 3 *)
length[];
