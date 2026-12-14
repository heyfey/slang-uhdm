package p;
  parameter int W = 5;
  typedef enum logic [W-1:0] {A = 0, B = 20} e;
  typedef e [1:0] t;
endpackage
module sub import p::*; (input t x, output t y);
  assign y = x;
endmodule
module dut import p::*; (input t x, output t y, output t z);
  sub s1 (.x(x), .y(y));
  sub s2 (.x(x), .y(z));
endmodule
