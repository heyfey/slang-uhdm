`define I sub u(.a(a[i]), .y(y[i]));
`define G for (genvar i = 0; i < 2; i++) begin : g `I end
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic [1:0] a, output logic [1:0] y);
  `G
endmodule
