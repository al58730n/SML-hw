(* Slide 50 - Tree traversals *)

datatype 'a BinaryTree = btempty |
    bt of 'a * 'a BinaryTree * 'a BinaryTree;

val Tree = bt(2,btempty,
    bt(3,btempty,
        bt(7,bt(6,bt(5,btempty,btempty),btempty),
            bt(8,btempty,btempty))));

fun inorder (btempty) = []
| inorder(bt(root:'a,left,right)) =
    inorder(left) @ (root :: inorder(right));

fun preorder (btempty) = []
| preorder(bt(root:'a,left,right)) =
    root :: (preorder(left) @ preorder(right));

fun postorder (btempty) = []
| postorder(bt(root:'a,left,right)) =
    (postorder(left) @ postorder(right)) @ (root :: []);

(* inorder *)
(* Test 1 *)
inorder(Tree);
(* Test 2 *)
inorder(bt(3,btempty,btempty));
(* Test 3 *)
inorder(btempty : int BinaryTree);

(* preorder *)
(* Test 1 *)
preorder(Tree);
(* Test 2 *)
preorder(bt(3,btempty,btempty));
(* Test 3 *)
preorder(btempty : int BinaryTree);

(* postorder *)
(* Test 1 *)
postorder(Tree);
(* Test 2 *)
postorder(bt(3,btempty,btempty));
(* Test 3 *)
postorder(btempty : int BinaryTree);
