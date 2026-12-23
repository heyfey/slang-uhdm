module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic [7:0] d;
  always_comb x = tagged a d[3:0];
endmodule
