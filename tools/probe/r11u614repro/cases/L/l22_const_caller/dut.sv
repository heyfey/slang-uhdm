package p;
  import "DPI-C" function bit d(string re, bit dg, output int r);
  function int f(string re, bit dg = 0);
    int retval, rv2;
    bit s;
    s = d(re, dg, retval);
    s = d(re, dg, rv2);
    return retval;
  endfunction
  function bit g(string e);
    return (f("x", 1) == 0);
  endfunction
endpackage
