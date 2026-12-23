program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endprogram
module top (input logic [3:0] x, output logic [3:0] y [2]);
  prg u [1:0] (.i(x), .o(y));
endmodule
