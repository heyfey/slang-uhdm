program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = {i[1:0], i[3:2]};
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
