package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  function automatic s_t f (int a, int b = 3); return s_t'(a + b); endfunction
  function automatic logic [7:0] c (int x); return f(x).a; endfunction
endpackage
module top; logic [7:0] r; initial r = p::c(1); endmodule
