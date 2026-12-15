(* Slide 54 - Sample binary trees *)
(* All five sample definitions on slide 54 are preserved. The lookup definition is copied from slide 49. *)

datatype 'a BinaryTree = btempty |
    bt of 'a * 'a BinaryTree * 'a BinaryTree;

val Tree = bt(2,btempty,
    bt(3,btempty,
        bt(7,bt(6,bt(5,btempty,btempty),btempty),
            bt(8,btempty,btempty))));

val Tree1 = bt(3,btempty,btempty);
val Tree2 = bt(5,bt(1,btempty,btempty),btempty);
val Tree3 = bt(7,bt(4,btempty,btempty),bt(12,btempty,btempty));
val Tree4 = bt("*",
    bt("/",bt("-",bt("7",btempty,btempty),bt("a",btempty,btempty)),
        bt("5",btempty,btempty)),
    bt("exp",bt("+",bt("a",btempty,btempty),bt("b",btempty,btempty)),
        bt("3",btempty,btempty)));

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

(* lookup *)
(* Test 1 *)
lookup(Tree,6);
(* Test 2 *)
lookup(Tree2,1);
(* Test 3 *)
lookup(Tree3,5);
