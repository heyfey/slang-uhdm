// the same package-parameter select in two modules
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module sub (input logic [1:0] j, output logic [7:0] o);
  assign o = tbl::LUT[j];
endmodule
module dut (input logic [1:0] i, output logic [7:0] o, output logic [7:0] o2);
  assign o = tbl::LUT[i];
  sub u (.j(i), .o(o2));
endmodule
