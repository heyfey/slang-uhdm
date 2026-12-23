program prg (input logic [3:0] i, output logic [3:0] o);
  wire [3:0] w;
  assign (strong0, weak1) w = i;
  assign o = w;
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
