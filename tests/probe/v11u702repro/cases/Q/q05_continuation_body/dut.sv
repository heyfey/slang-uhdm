module top(input logic [7:0] a, output logic [7:0] y);
// synthesis translate_off
  `define ADDK(x) ((x) + \
     8'd1)
// synthesis translate_on
`ifdef ADDK
  assign y = ~a;
`else
  assign y = a;
`endif
endmodule
