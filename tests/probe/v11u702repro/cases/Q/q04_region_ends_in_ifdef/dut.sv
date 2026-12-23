module top(input logic [7:0] a, output logic [7:0] y);
`ifdef NEVER_SET
// synthesis translate_off
  `define SIMUL_ONLY 1
// synthesis translate_on
`endif
`ifdef SIMUL_ONLY
  assign y = ~a;
`else
  assign y = a;
`endif
endmodule
