// a module parameter initialised by a package-parameter select indexed by another module parameter
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module dut #(parameter int K = 3, parameter logic [7:0] P = tbl::LUT[K]) (output logic [7:0] o);
  assign o = P;
endmodule
