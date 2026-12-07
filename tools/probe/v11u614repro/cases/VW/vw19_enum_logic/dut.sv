package p;
  typedef enum logic [3:0] {E0, E1} e_t;
  import "DPI-C" function int x(string re);
  function int f(string re, e_t dg);
    return x(re);
  endfunction
  function bit g(string e);
    return (f(e, E1) == 0);
  endfunction
endpackage
