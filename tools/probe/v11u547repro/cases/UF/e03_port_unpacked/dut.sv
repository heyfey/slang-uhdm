// unitParamBoundCloneUseFile547: v11u547 attack UF/e03_port_unpacked
`include "params.svh"
module dut(input logic a [FW], output logic y);
  assign y = a[0] ^ a[1];
endmodule
