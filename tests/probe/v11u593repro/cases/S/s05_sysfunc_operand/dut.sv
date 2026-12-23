program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = $unsigned(i) + $clog2(8);
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
