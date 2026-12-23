module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  parameter logic [7:0] K = 8'h3c;
  u x;
  always_comb x = tagged b K;
endmodule
