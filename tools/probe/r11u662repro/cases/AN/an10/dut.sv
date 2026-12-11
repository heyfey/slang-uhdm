typedef logic [4:0] V;
module top (input logic x, V [1:0] b, output logic [3:0] o);
  assign o = x ? b[1][3:0] : 4'd0;
endmodule
