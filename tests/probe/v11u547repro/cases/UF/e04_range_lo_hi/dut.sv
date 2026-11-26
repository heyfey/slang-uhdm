// unitParamBoundCloneUseFile547: v11u547 attack UF/e04_range_lo_hi
`include "params.svh"
module dut(input logic a, output logic [1:0] y);
  logic o [LO:HI];
  assign o[LO] = a;
  assign o[HI] = ~a;
  assign y = {o[HI], o[LO]};
endmodule
