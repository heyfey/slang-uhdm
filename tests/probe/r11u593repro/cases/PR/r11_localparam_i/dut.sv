program prg (input logic [3:0] i, output logic [3:0] o);
  localparam logic [3:0] L = 4'd3;
  assign o = i ^ L;
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
