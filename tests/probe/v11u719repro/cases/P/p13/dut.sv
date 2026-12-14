package q;
  parameter int W = 4;
  typedef logic [7:0] byte8;
  typedef logic signed [5:0] s6;
  typedef logic one;
  typedef logic [1:0][3:0] pa2;
  typedef byte8 b8alias;
  typedef logic [W-1:0] wv;
endpackage
module child (input q::byte8 [2:0] i1, output q::byte8 [2:0] o1);
  assign o1 = i1;
endmodule
module top (input logic [23:0] x, output logic [23:0] y0);
  for (genvar k = 0; k < 3; k++) begin : g
    child c (.i1(x), .o1());
  end
  assign y0 = x;
endmodule
