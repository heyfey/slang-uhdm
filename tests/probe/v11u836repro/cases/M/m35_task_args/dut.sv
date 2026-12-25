`define T task automatic t(input logic x, output logic z); z = ~x; endtask
module top(input logic a, output logic y);
  `T
  always_comb t(a, y);
endmodule
