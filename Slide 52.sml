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

preorder(Expression);
preorder(bt("x",btempty,btempty));
preorder(btempty : string BinaryTree);

postorder(Expression);
postorder(bt("x",btempty,btempty));
postorder(btempty : string BinaryTree);
