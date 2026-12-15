(* Slide 51 - Expression tree and inorder *)
(* The datatype and traversal are from slides 48 and 50. *)

datatype 'a BinaryTree = btempty |
    bt of 'a * 'a BinaryTree * 'a BinaryTree;

fun inorder (btempty) = []
| inorder(bt(root:'a,left,right)) =
    inorder(left) @ (root :: inorder(right));

val Expression = bt("+",
    bt("*",
        bt("+",bt("2",btempty,btempty),bt("5",btempty,btempty)),
        bt("*",bt("3",btempty,btempty),bt("4",btempty,btempty))),
    bt("*",bt("1",btempty,btempty),bt("6",btempty,btempty)));

(* inorder on expression trees *)
(* Test 1 *)
inorder(Expression);
(* Test 2 *)
inorder(bt("x",btempty,btempty));
(* Test 3 *)
inorder(btempty : string BinaryTree);
