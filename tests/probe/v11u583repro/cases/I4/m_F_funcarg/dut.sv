package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { int i; int j; int k; } flat_t;
  localparam flat_t O = '{i: 1, j: 2, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
module top; import p::*; int x;
  function automatic int f(cfg_t c = C); return c.b; endfunction
  initial x = f();
endmodule
