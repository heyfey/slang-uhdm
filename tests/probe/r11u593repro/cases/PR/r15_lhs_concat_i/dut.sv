program prg (input logic [3:0] i, output logic [3:0] o);
  logic [1:0] a, b;
  assign {a, b} = i;
  assign o = {b, a};
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
