program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endprogram
module ma (input logic [3:0] x, output logic [3:0] y);
  prg ua (.i(x), .o(y));
endmodule
module mb (input logic [3:0] x, output logic [3:0] y);
  prg ub (.i(x), .o(y));
endmodule
module top (input logic [3:0] x, output logic [3:0] y, z);
  ma a (.x(x), .y(y));
  mb b (.x(x), .y(z));
endmodule
