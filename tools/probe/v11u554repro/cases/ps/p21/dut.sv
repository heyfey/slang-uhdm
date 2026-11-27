// a package-parameter select as a port actual
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module sub (input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule
module dut (input logic [1:0] i, output logic [7:0] o);
  sub u (.a(tbl::LUT[i]), .y(o));
endmodule
