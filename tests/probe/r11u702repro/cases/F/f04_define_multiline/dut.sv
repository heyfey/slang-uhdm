module top(input logic [7:0] a, output logic [7:0] y);
// synthesis translate_off
  `define TWO_LINE(x) \
     ((x) ^ 8'hff)
// synthesis translate_on
`ifdef TWO_LINE
  assign y = `TWO_LINE(a);
`else
  assign y = a;
`endif
endmodule
