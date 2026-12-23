package p;
  parameter int W = 5;
  parameter int N = 32/W;
  typedef enum logic [(W*1)-1:0] {A = 0, B = 20} e;
  typedef e [N-1:0] t;
endpackage
module dut import p::*; (input t x, output t y);
  assign y = x;
endmodule
