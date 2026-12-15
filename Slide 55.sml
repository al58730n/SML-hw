(* Slide 55 - Lookup and traversal executions *)
(* The additional slide example lookup(btempty,6) is tested on slide 49. Dependencies from slides 48–51 are included. *)

datatype 'a BinaryTree = btempty |
    bt of 'a * 'a BinaryTree * 'a BinaryTree;

val Tree = bt(2,btempty,
    bt(3,btempty,
        bt(7,bt(6,bt(5,btempty,btempty),btempty),
            bt(8,btempty,btempty))));

val Expression = bt("+",
    bt("*",
        bt("+",bt("2",btempty,btempty),bt("5",btempty,btempty)),
        bt("*",bt("3",btempty,btempty),bt("4",btempty,btempty))),
    bt("*",bt("1",btempty,btempty),bt("6",btempty,btempty)));

fun lookup (btempty,_) = false
| lookup(bt(root:int,left,right),x:int) =
    if (x = root) then true
    else (if (x <= root) then lookup(left,x)
          else lookup(right,x) );

fun inorder (btempty) = []
| inorder(bt(root:'a,left,right)) =
    inorder(left) @ (root :: inorder(right));

fun preorder (btempty) = []
| preorder(bt(root:'a,left,right)) =
    root :: (preorder(left) @ preorder(right));

fun postorder (btempty) = []
| postorder(bt(root:'a,left,right)) =
    (postorder(left) @ postorder(right)) @ (root :: []);

(* lookup *)
(* Test 1 *)
lookup(Tree,1);
(* Test 2 *)
lookup(Tree,8);
(* Test 3 *)
lookup(Tree,9);

(* inorder *)
(* Test 1 *)
inorder(Tree);
(* Test 2 *)
inorder(Expression);
(* Test 3 *)
inorder(btempty : int BinaryTree);

(* preorder *)
(* Test 1 *)
preorder(Tree);
(* Test 2 *)
preorder(Expression);
(* Test 3 *)
preorder(btempty : int BinaryTree);

(* postorder *)
(* Test 1 *)
postorder(Tree);
(* Test 2 *)
postorder(Expression);
(* Test 3 *)
postorder(btempty : int BinaryTree);
