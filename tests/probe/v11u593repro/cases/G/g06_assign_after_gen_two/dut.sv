program prg (input logic [3:0] i, output logic [3:0] o);
  logic [3:0] t;
  if (1) begin : g
    assign t = i;
  end
  assign o = t;
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
