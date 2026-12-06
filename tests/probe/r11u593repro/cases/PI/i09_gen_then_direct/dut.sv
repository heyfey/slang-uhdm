program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  if (1) begin : g
    prg u1 (.i(x), .o(y));
  end
  prg u2 (.i(x), .o(z));
endmodule
