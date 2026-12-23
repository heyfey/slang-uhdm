module top(input logic [7:0] a, output logic [7:0] y);
// synthesis translate_off
`ifndef VERILATOR
  `define SIMUL_ONLY 1
`endif
// synthesis translate_on
`ifdef SIMUL_ONLY
  assign y = ~a;
`else
  assign y = a;
`endif
endmodule
