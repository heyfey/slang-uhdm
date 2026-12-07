package p;
  import "DPI-C" function bit d(string re, bit dg, output int r);
  function bit g0(string e);
    return (f(e, 1) == 0);
  endfunction
  function int f(string re, bit dg = 0);
    int retval;
    bit s;
    s = d(re, dg, retval);
    return retval;
  endfunction
  function bit g1(string e);
    return (f(e, 1) == 0);
  endfunction
endpackage
