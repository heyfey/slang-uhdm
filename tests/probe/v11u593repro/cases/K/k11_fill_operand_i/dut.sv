program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i | '0;
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u1 (.i(x), .o(y));
endmodule
