package p;
  typedef bit [3:0] b4_t;
  import "DPI-C" function int x(string re);
  function int f(string re, b4_t dg);
    return x(re);
  endfunction
  function bit g(string e);
    return (f(e, 17) == 0);
  endfunction
endpackage
