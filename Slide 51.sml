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

inorder(Expression);
inorder(bt("x",btempty,btempty));
inorder(btempty : string BinaryTree);
