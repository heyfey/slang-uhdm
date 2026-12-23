package p;
  parameter int N = 6;
  typedef enum logic [4:0] {A = 0, B = 20} e;
  typedef e [N-1:0] t;
endpackage
module dut import p::*; (input t x, output t y);
  assign y = x;
endmodule
