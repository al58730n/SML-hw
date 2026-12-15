(* Slide 48 - Binary tree datatype *)

datatype 'a BinaryTree = btempty |
    bt of 'a * 'a BinaryTree * 'a BinaryTree;

val Tree = bt(2,btempty,
    bt(3,btempty,
        bt(7,bt(6,bt(5,btempty,btempty),btempty),
            bt(8,btempty,btempty))));

(* Tree values *)
(* Test 1 *)
Tree;
(* Test 2 *)
bt(3,btempty,btempty);
(* Test 3 *)
(btempty : int BinaryTree);
