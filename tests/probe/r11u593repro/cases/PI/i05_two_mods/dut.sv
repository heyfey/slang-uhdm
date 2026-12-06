program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endprogram
module m1 (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u (.i(x), .o(y));
  m1 a (.x(x), .y(z));
endmodule
