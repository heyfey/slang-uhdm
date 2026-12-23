package pkglong;
  parameter int unsigned AVAL = 4;
endpackage
module dut #(parameter int unsigned B = 8) (output logic [31:0] o);
  localparam int unsigned W = (B == pkglong::AVAL) ? 1 : 2;
  assign o = W;
endmodule
