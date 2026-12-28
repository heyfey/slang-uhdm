package pk;
  parameter int PW = 6;
endpackage
module top #(parameter int W = 4, parameter V = 5, parameter logic [3:0] LW = 4'd3)
  (input logic [7:0] a, output logic [7:0] y0, y1, y2, y3, y4, y5);
  localparam int LP = 3;
  assign y0 = (W)'(a);
  assign y1 = (V)'(a);
  assign y2 = (LP)'(a);
  assign y3 = (pk::PW)'(a);
  assign y4 = (LW)'(a);
  always_comb y5 = (W)'(a) + (V)'(a);
endmodule
