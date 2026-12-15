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

left_subtree(Tree);
left_subtree(bt(5,bt(1,btempty,btempty),btempty));
left_subtree(btempty : int BinaryTree);

right_subtree(Tree);
right_subtree(bt(5,btempty,bt(7,btempty,btempty)));
right_subtree(btempty : int BinaryTree);

label(Tree);
label(bt(7,btempty,btempty));
(label(btempty : int BinaryTree) handle label_has_nil_argument => ~1);
