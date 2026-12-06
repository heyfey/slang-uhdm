program prg (input logic [3:0] i, output logic [3:0] o);
  logic [3:0] a [2], b [2];
  assign a = '{i, ~i};
  assign b = a;
  assign o = b[1];
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
