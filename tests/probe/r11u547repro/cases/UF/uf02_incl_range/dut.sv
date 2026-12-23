// § unitParamBoundCloneUseFile547: the same parameter as a [l:r] bound
`include "params.svh"
module dut(input logic a, output logic [1:0] y);
  logic o [FW-1:0];
  logic p [0:FW];
  assign o[0] = a;
  assign o[1] = ~a;
  assign p[0] = a;
  assign y = {o[1], o[0]};
endmodule
