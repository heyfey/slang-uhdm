// a module localparam selecting a package parameter by a module parameter
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module dut #(parameter int K = 1) (output logic [7:0] o);
  localparam logic [7:0] V = tbl::LUT[K];
  assign o = V;
endmodule
