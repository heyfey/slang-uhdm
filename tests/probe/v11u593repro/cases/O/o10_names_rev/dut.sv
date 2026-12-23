program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg zz (.i(x), .o(y));
  prg aa (.i(x), .o(z));
endmodule
