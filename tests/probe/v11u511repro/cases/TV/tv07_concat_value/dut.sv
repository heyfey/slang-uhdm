module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic [3:0] d, e;
  always_comb x = tagged b {d, e};
endmodule
