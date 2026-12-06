program prg (input logic [3:0] i, output logic [3:0] o);
  assign o[1:0] = '0;
  assign o[3:2] = i[1:0];
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u1 (.i(x), .o(y));
endmodule
