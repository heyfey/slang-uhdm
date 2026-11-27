// index an operation of two signals
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module dut (input logic [1:0] a, input logic [1:0] b, output logic [7:0] o);
  assign o = tbl::LUT[a ^ b];
endmodule
