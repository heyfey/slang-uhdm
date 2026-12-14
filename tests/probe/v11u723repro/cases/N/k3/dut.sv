package p;
  parameter int W = 5;
  typedef enum logic [W-1:0] {A = 0, B = 20} e;
  typedef e [1:0] t;
endpackage
module dut (input p::t x, output p::t y);
  p::t v;
  assign v = x;
  assign y = v;
endmodule
