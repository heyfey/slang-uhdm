program prg (input logic [3:0] i, output logic [3:0] o);
  if (1) begin : g
    assign o = '0;
  end
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u1 (.i(x), .o(y));
endmodule
