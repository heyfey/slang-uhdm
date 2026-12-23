module top(input logic [7:0] a, output logic [7:0] y);
// synthesis translate_off
  `define W 8
  wire [`W-1:0] sim_only = a + 8'd1;
// synthesis translate_on
  assign y = a;
endmodule
