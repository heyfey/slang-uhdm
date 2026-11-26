// unitParamBoundCloneUseFile547: v11u547 attack UF/e02_packed_bound_ctl
`include "params.svh"
module dut(input logic [FW-1:0] a, output logic [FW-1:0] y);
  assign y = ~a;
endmodule
