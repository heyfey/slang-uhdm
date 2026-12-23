program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i[0] ? i : 4'd0;
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
