package p;
  import "DPI-C" function bit d(output int r, string re, bit dg);
  function int f(string re, bit dg = 0);
    int retval;
    bit s;
    s = d(retval, re, dg);
    return retval;
  endfunction
  function bit g(string e);
    return (f(e, 1) == 0);
  endfunction
endpackage
