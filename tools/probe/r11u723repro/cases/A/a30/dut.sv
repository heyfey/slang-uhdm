package p;
  parameter int W = 5;
  typedef enum logic [W-1:0] {A = 0, B = 20} e;
  typedef e [1:0] t;
endpackage
module dut import p::*; (input logic [9:0] x, output logic [9:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    t v;
    assign v = x;
  end
  assign y = x;
endmodule
