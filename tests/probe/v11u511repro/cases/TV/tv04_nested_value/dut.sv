module top;
  typedef union tagged packed { logic [3:0] p; logic [3:0] q; } in_t;
  typedef union tagged packed { in_t a; logic [3:0] b; } u;
  u x; logic [3:0] d;
  always_comb x = tagged a tagged p d;
endmodule
