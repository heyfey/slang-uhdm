program prg (input logic [3:0] i, output logic [3:0] o);
  wire [3:0] n;
  logic [3:0] v;
  assign n = i;
  assign v = n;
  assign o = v;
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
