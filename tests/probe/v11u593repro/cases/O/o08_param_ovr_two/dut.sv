program prg #(parameter int P = 1) (input logic [3:0] i, output logic [3:0] o);
  assign o = i + P;
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg #(.P(2)) u1 (.i(x), .o(y));
  prg #(.P(5)) u2 (.i(x), .o(z));
endmodule
