program prg #(parameter int K = 1) (input logic [3:0] i, output logic [3:0] o);
  assign o = i + K;
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg #(.K(2)) u1 (.i(x), .o(y));
  prg #(.K(3)) u2 (.i(x), .o(z));
endmodule
