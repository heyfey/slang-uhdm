`define TD typedef logic [3:0] n_t; n_t v;
module top(input logic [3:0] a, output logic [3:0] y);
  `TD
  assign v = a;
  assign y = v;
endmodule
