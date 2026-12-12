package p; typedef logic [1:0][3:0] t; endpackage
module top(input logic [7:0] pf, output logic [7:0] o);
  for (genvar x = 0; x < 1; x++) begin : g
    p::t a [2];
  end
endmodule
