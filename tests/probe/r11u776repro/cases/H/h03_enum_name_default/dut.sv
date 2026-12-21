package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  function automatic int f (int a, e_t b = B); return a + int'(b); endfunction
  function automatic int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
