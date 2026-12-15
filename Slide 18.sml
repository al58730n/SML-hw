fun max(x:int,y:int,z:int) =
    if ((x>y) andalso (x>z)) then x
    else (if (y>z) then y else z);

max(3,2,2);
max(2,9,5);
max(2,5,9);
