package p;
  import "DPI-C" function bit d2(string re, output int r, output int q);
  function int f(string re);
    int retval, qv;
    bit s;
    qv = 1;
    s = d2(re, retval, qv);
    return retval + qv;
  endfunction
  function bit g(string e);
    return (f(e) == 0);
  endfunction
endpackage
