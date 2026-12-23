program prg #(parameter logic [3:0] P = 4'd1) (input logic [3:0] i, output logic [3:0] o);
  assign o = P;
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg #(.P(4'd2)) u1 (.i(x), .o(y));
  prg #(.P(4'd7)) u2 (.i(x), .o(z));
endmodule
