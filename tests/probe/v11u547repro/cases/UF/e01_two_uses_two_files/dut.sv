// unitParamBoundCloneUseFile547: v11u547 attack UF/e01_two_uses_two_files
`include "params.svh"
`include "sub.svh"
module dut(input logic a, output logic [2:0] y);
  logic o [FW];
  logic [2:0] w;
  assign o[0] = a;
  assign o[1] = ~a;
  sub u (.a(a), .y(w));
  assign y = {o[1], o[0], w[0]};
endmodule
