interface prg #(parameter int B = 1) (input logic [3:0] i, output logic [3:0] o);
  assign o[B+:2] = i[1:0];
  assign o[0] = i[3];
  assign o[3] = i[2];
endinterface
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
