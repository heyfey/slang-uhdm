`define GD genvar x; genvar i;
module top(output logic [3:0] o);
  genvar j0;
  `GD
  genvar j;
  for (j0 = 0; j0 < 1; j0++) begin : a assign o[0] = 1'b0; end
  for (x = 0; x < 1; x++) begin : b assign o[1] = 1'b0; end
  for (i = 0; i < 1; i++) begin : c assign o[2] = 1'b0; end
  for (j = 0; j < 1; j++) begin : d assign o[3] = 1'b0; end
endmodule
