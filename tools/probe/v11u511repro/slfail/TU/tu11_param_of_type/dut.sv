module top;
  typedef union tagged packed { logic [3:0] a; logic [3:0] b; } u;
  parameter u P = tagged b 4'd5;
  u x;
  initial x = P;
endmodule
