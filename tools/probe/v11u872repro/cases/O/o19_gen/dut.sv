module top;
  for (genvar i = 0; i < 3; i++) begin : g
    wire a;
`include "gw.vh"
    wire c;
  end
endmodule
