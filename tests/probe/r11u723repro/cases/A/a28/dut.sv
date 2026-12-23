package p;
  parameter int W = 5;
  typedef enum logic [0:W-1] {A = 0, B = 20} e;
  typedef e [1:0] t;
endpackage
module dut import p::*; (input t x, output t y);
  assign y = x;
endmodule
