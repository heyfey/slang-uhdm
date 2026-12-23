program prg (input logic [3:0] i, output logic [3:0] o);
  logic [3:0] v = 4'd1;
  assign o = i;
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
