// unitParamBoundCloneUseFile547: v11u547 attack UF/e05_localparam_unit
`include "params.svh"
module dut(input logic a, output logic [1:0] y);
  logic o [FW];
  for (genvar i = 0; i < FW; i++) begin : g
    assign o[i] = a ^ i[0];
  end
  assign y = {o[1], o[0]};
endmodule
