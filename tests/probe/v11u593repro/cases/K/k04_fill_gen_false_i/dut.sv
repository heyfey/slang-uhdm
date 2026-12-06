program prg (input logic [3:0] i, output logic [3:0] o);
  if (0) begin : g
    assign o = '0;
  end
  assign o = i;
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u1 (.i(x), .o(y));
endmodule
