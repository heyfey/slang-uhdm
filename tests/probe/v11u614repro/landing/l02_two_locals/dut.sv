package p;
  import "DPI-C" function bit d(string re, output int q, output int r);
  function int f(string re, bit dg = 0);
    int a;
    int retval;
    bit s;
    s = d(re, a, retval);
    return retval;
  endfunction
  function bit g(string e); return (f(e, 1) == 0); endfunction
endpackage
