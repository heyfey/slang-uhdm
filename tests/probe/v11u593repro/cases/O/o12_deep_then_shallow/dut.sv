program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endprogram
module leaf (input logic [3:0] x, output logic [3:0] y);
  prg u0 (.i(x), .o(y));
endmodule
module mid (input logic [3:0] x, output logic [3:0] y, z);
  prg um (.i(x), .o(z));
  leaf l (.x(x), .y(y));
endmodule
module top (input logic [3:0] x, output logic [3:0] y, z, w);
  mid m (.x(x), .y(y), .z(z));
  prg ut (.i(x), .o(w));
endmodule
