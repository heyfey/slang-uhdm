package p;
  parameter int W = 5;
  typedef enum logic [W-1:0] {A = 0, B = 20} e;
  typedef e [1:0] t;
endpackage
module ma import p::*; (input t x, output t y);
  assign y = x;
endmodule
module mb import p::*; (input logic [9:0] x, output logic [9:0] y);
  t v;
  assign v = x;
  assign y = v;
endmodule
module dut (input p::t x, output p::t y0, output logic [9:0] y1);
  ma a0 (.x(x), .y(y0));
  mb b0 (.x(x), .y(y1));
endmodule
