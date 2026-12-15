(* Slide 52 - Expression tree preorder and postorder *)

datatype 'a BinaryTree = btempty |
    bt of 'a * 'a BinaryTree * 'a BinaryTree;

fun preorder (btempty) = []
| preorder(bt(root:'a,left,right)) =
    root :: (preorder(left) @ preorder(right));

fun postorder (btempty) = []
| postorder(bt(root:'a,left,right)) =
    (postorder(left) @ postorder(right)) @ (root :: []);

val Expression = bt("+",
    bt("*",
        bt("+",bt("2",btempty,btempty),bt("5",btempty,btempty)),
        bt("*",bt("3",btempty,btempty),bt("4",btempty,btempty))),
    bt("*",bt("1",btempty,btempty),bt("6",btempty,btempty)));

(* preorder on expression trees *)
(* Test 1 *)
preorder(Expression);
(* Test 2 *)
preorder(bt("x",btempty,btempty));
(* Test 3 *)
preorder(btempty : string BinaryTree);

(* postorder on expression trees *)
(* Test 1 *)
postorder(Expression);
(* Test 2 *)
postorder(bt("x",btempty,btempty));
(* Test 3 *)
postorder(btempty : string BinaryTree);
