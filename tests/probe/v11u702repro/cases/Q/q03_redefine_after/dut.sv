module top(input logic [7:0] a, output logic [7:0] y);
// synthesis translate_off
  `define WV 5
// synthesis translate_on
`define WV 3
  assign y = a + `WV;
endmodule
