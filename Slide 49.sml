(* Slide 49 - Binary search tree lookup *)
(* Other original calls: lookup(Tree,9) = false; lookup(Tree,8) = true. The wildcard _ is visible in the slide image. *)

datatype 'a BinaryTree = btempty |
    bt of 'a * 'a BinaryTree * 'a BinaryTree;

val Tree = bt(2,btempty,
    bt(3,btempty,
        bt(7,bt(6,bt(5,btempty,btempty),btempty),
            bt(8,btempty,btempty))));

fun lookup (btempty,_) = false
| lookup(bt(root:int,left,right),x:int) =
    if (x = root) then true
    else (if (x <= root) then lookup(left,x)
          else lookup(right,x) );

(* lookup *)
(* Test 1 *)
lookup(Tree,6);
(* Test 2 *)
lookup(Tree,1);
(* Test 3 *)
lookup(btempty,6);
