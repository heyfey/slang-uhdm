program prg (input logic [3:0] i, output logic [3:0] o);
  parameter logic [3:0] P = 4'd3;
  assign o = P;
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
