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

lookup(Tree,1);
lookup(Tree,8);
lookup(Tree,9);

inorder(Tree);
inorder(Expression);
inorder(btempty : int BinaryTree);

preorder(Tree);
preorder(Expression);
preorder(btempty : int BinaryTree);

postorder(Tree);
postorder(Expression);
postorder(btempty : int BinaryTree);
