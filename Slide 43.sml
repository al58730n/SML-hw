fun apply(f,L) =
    if (L=[]) then []
    else f(hd(L))::(apply(f,tl(L)));

fun square(x) = (x:int)*x;

fun exp(x,0) = 1
| exp(x,y) = x * exp(x,y-1);

apply(square,[2,3,4]);
apply(square,[0,~2]);
apply(square,[]);

exp(2,3);
exp(3,2);
exp(5,0);
