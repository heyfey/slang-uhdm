package p;
  import "DPI-C" function int x(string re);
  typedef logic [3:0] n4_t;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s4_t;
  function int f(string re, logic signed [3:0] dg);
    return x(re);
  endfunction
  function bit g(string e);
    return (f(e, 1) == 0);
  endfunction
endpackage
