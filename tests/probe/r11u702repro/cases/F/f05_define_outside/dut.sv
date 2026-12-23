module top(input logic [7:0] a, output logic [7:0] y);
  `define SIMUL_ONLY 1
// synthesis translate_off
  wire [7:0] sim_only = a + 8'd1;
// synthesis translate_on
`ifdef SIMUL_ONLY
  assign y = ~a;
`else
  assign y = a;
`endif
endmodule
