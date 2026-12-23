program prg #(parameter int W = 4) (input logic [W-1:0] i, output logic [W-1:0] o);
  assign o = i;
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  logic [7:0] q;
  prg #(.W(4)) u1 (.i(x), .o(y));
  prg #(.W(8)) u2 (.i({x,x}), .o(q));
endmodule
