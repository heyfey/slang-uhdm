// a select as a ternary operand (the law abstains)
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module dut (input logic c, input logic [1:0] sel, output logic [7:0] o);
  assign o = c ? tbl::LUT[sel] : 8'h0;
endmodule
