(* Slide 53 - Binary tree processing *)
(* The slide image confirms the underscores. The third label test catches the expected exception so the file continues running. *)

datatype 'a BinaryTree = btempty |
    bt of 'a * 'a BinaryTree * 'a BinaryTree;

fun left_subtree btempty = btempty
| left_subtree(bt(_,left,_)) = left;

fun right_subtree btempty = btempty
| right_subtree(bt(_,_,right)) = right;

exception label_has_nil_argument;

fun label btempty = raise label_has_nil_argument
| label(bt(value,_,_)) = value;

val Tree = bt(2,btempty,
    bt(3,btempty,
        bt(7,bt(6,bt(5,btempty,btempty),btempty),
            bt(8,btempty,btempty))));

(* left_subtree *)
(* Test 1 *)
left_subtree(Tree);
(* Test 2 *)
left_subtree(bt(5,bt(1,btempty,btempty),btempty));
(* Test 3 *)
left_subtree(btempty : int BinaryTree);

(* right_subtree *)
(* Test 1 *)
right_subtree(Tree);
(* Test 2 *)
right_subtree(bt(5,btempty,bt(7,btempty,btempty)));
(* Test 3 *)
right_subtree(btempty : int BinaryTree);

(* label *)
(* Test 1 *)
label(Tree);
(* Test 2 *)
label(bt(7,btempty,btempty));
(* Test 3 *)
(label(btempty : int BinaryTree) handle label_has_nil_argument => ~1);
