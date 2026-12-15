datatype 'a BinaryTree = btempty |
    bt of 'a * 'a BinaryTree * 'a BinaryTree;

val Tree = bt(2,btempty,
    bt(3,btempty,
        bt(7,bt(6,bt(5,btempty,btempty),btempty),
            bt(8,btempty,btempty))));

fun lookup (btempty,_) = false
| lookup(bt(root:int,left,right),x:int) =
    if (x = root) then true
    else (if (x <= root) then lookup(left,x)
          else lookup(right,x) );

lookup(Tree,6);
lookup(Tree,1);
lookup(btempty,6);
