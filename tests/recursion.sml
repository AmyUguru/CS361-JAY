fun factorial(x) =
    if x=0 then 1
    else x*factorial(x-1);

factorial(5);
factorial(10);

fun gcd(m,n):int =
    if m=n then n
    else if m>n then gcd(m-n,n)
    else gcd(m,n-m);
gcd(12,30);
gcd(1,20);