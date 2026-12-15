(* Slide 38 - Pattern matching reverse *)

fun reverse(nil) = nil
| reverse(x::xs) = reverse(xs) @ [x];

(* reverse *)
(* Test 1 *)
reverse[1,2,3];
(* Test 2 *)
reverse[1.2,2.3,3.4];
(* Test 3 *)
reverse([] : int list);
