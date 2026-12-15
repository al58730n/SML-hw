datatype Nat = Zero | Suc of Nat;

fun plus n Zero = n
| plus n (Suc(p)) = Suc(plus n p);

fun times n Zero = Zero
| times n (Suc(p)) = plus (times n p) n;

plus (Suc(Zero)) (Suc(Zero));
plus (Suc(Zero)) Zero;
plus (Suc(Suc(Zero))) (Suc(Zero));

times (Suc(Zero)) (Suc(Zero));
times (Suc(Suc(Zero))) Zero;
times (Suc(Suc(Zero))) (Suc(Suc(Zero)));
