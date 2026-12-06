program prg (input logic [3:0] i, output logic [3:0] o);
  logic [3:0] t;
  assign o = i;
  initial t = i;
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
