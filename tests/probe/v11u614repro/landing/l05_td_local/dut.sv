package p;
  import "DPI-C" function bit d(string re, bit dg, output int r);
  typedef int i_t;
  function int f(string re, bit dg = 0);
    i_t retval;
    bit s;
    s = d(re, dg, retval);
    return retval;
  endfunction
  function bit g(string e); return (f(e, 1) == 0); endfunction
endpackage
