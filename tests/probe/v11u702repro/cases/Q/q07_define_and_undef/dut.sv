`define KEEPME 1
module top(input logic [7:0] a, output logic [7:0] y);
// synthesis translate_off
  `define OTHER 1
  `undef KEEPME
// synthesis translate_on
`ifdef KEEPME
  assign y = ~a;
`else
  assign y = a;
`endif
endmodule
