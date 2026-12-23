`define WV 2
module top(input logic [7:0] a, output logic [7:0] y);
// synthesis translate_off
  `define WV 5
// synthesis translate_on
  assign y = a + `WV;
endmodule
