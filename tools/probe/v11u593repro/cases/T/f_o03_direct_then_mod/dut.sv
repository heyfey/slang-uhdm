interface prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endinterface
module mid (input logic [3:0] x, output logic [3:0] y);
  prg u0 (.i(x), .o(y));
endmodule
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(z));
  mid m (.x(x), .y(y));
endmodule
