program prg #(parameter int K = 1) (input logic [3:0] i, output logic [3:0] o);
  assign o = i + K;
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg #(.K(2)) u (.i(x), .o(y));
endmodule
