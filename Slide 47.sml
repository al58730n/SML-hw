datatype Nat = Zero | Suc of Nat;

fun natint Zero = 0
| natint (Suc(n)) = natint(n) + 1;

fun intnat 0 = Zero
| intnat n = Suc(intnat(n-1));

natint(Suc(Suc(Suc(Zero))));
natint(Zero);
natint(Suc(Zero));

intnat(3);
intnat(0);
intnat(2);
