module top(input logic [7:0] a, output logic [7:0] y, output logic [7:0] z);
// synthesis translate_off
  `define FIRST_ONE 1
// synthesis translate_on
`ifdef FIRST_ONE
  assign y = ~a;
`else
  assign y = a;
`endif
// synopsys translate_off
  `define SECOND_ONE 1
// synopsys translate_on
`ifndef SECOND_ONE
  assign z = a ^ 8'h5;
`else
  assign z = a;
`endif
endmodule
