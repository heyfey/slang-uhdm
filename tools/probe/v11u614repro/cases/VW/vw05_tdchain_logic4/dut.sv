package p;
  typedef logic [3:0] a_t;
  typedef a_t b_t;
  import "DPI-C" function int x(string re);
  function int f(string re, b_t dg);
    return x(re);
  endfunction
  function bit g(string e);
    return (f(e, 1) == 0);
  endfunction
endpackage
