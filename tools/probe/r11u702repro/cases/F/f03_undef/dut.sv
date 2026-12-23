`define KEEP 1
module top(input logic [7:0] a, output logic [7:0] y);
// synthesis translate_off
  `undef KEEP
// synthesis translate_on
`ifdef KEEP
  assign y = ~a;
`else
  assign y = a;
`endif
endmodule
