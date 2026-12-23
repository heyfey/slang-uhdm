// § unitParamBoundCloneUseFile547: a $unit parameter from an included file as an unpacked size
`include "params.svh"
module dut(input logic a, output logic [1:0] y);
  logic o [FW];
  assign o[0] = a;
  assign o[1] = ~a;
  assign y = {o[1], o[0]};
endmodule
