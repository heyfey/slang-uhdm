// control for § unitParamBoundCloneUseFile547: the parameter in the same file
parameter int FW = 2;
module dut(input logic a, output logic [1:0] y);
  logic o [FW];
  assign o[0] = a;
  assign o[1] = ~a;
  assign y = {o[1], o[0]};
endmodule
