`include "arch.svh"
module m(output logic [31:0] o);
  localparam int unsigned M = MTRIG_NUM;
  assign o = M;
endmodule
