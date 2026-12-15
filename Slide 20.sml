fun gcd(m,n):int = if m=n then n
    else if m>n then gcd(m-n,n)
    else gcd(m,n-m);

gcd(12,30);
gcd(1,20);
gcd(125,56345);
