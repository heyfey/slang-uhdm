package p;
  typedef struct packed { int a; int b; } s_t;
  function automatic s_t mk(); return '{a: 1, b: 2}; endfunction
  localparam s_t D = mk();
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
