function hc = hash_function(elem, nhf, R)
    
    a = R.a(nhf);
    b = R.b(nhf);

    hc = mod(a * elem + b * elem);
end