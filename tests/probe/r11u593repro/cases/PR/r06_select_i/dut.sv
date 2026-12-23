program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = {2'b0, i[1:0]};
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
