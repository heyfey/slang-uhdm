package p;
  parameter int W = 5;
  typedef enum logic [W-1:0] {A = 0, B = 20} e;
  typedef e [1:0] t;
  typedef e [2:0] t2;
endpackage
module dut import p::*; (input t x, output t y, input t2 x2, output t2 y2);
  assign y = x;
  assign y2 = x2;
endmodule
