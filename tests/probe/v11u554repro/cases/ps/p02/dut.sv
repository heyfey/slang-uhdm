// indexed by a module parameter
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module dut #(parameter int K = 2) (output logic [7:0] o);
  assign o = tbl::LUT[K];
endmodule
