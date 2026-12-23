module top(input logic [7:0] a, output logic [7:0] y);
// synopsys translate_off
  `define SIMUL_ONLY 1
// synopsys translate_on
`ifdef SIMUL_ONLY
  assign y = ~a;
`else
  assign y = a;
`endif
endmodule
