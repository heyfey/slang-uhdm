package p;
  import "DPI-C" function int x(string re);
  typedef logic [3:0] n4_t;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s4_t;
  function int f(logic [3:0] dg, string re);
    return x(re);
  endfunction
  function bit g(string e);
    return (f(8'h1, e) == 0);
  endfunction
endpackage
