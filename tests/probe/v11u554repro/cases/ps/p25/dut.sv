// a package-parameter select in a variable declaration initialiser
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module dut (input logic [1:0] i, output logic [7:0] o);
  wire [7:0] w = tbl::LUT[i];
  assign o = w;
endmodule
