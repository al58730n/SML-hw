(* Slide 20 - Greatest common divisor *)
(* Additional original example: gcd(126,2357) = 1. The subtraction-based algorithm expects positive inputs. *)

fun gcd(m,n):int = if m=n then n
    else if m>n then gcd(m-n,n)
    else gcd(m,n-m);

(* gcd *)
(* Test 1 *)
gcd(12,30);
(* Test 2 *)
gcd(1,20);
(* Test 3 *)
gcd(125,56345);
