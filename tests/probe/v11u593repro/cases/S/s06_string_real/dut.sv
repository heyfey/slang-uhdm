program prg (input logic [3:0] i, output logic [3:0] o);
  logic [31:0] s;
  real r;
  assign s = "ab";
  assign r = 1.5;
  assign o = i;
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
