typedef logic [4:0] V;
module top (input logic x, V b, output logic [3:0] o);
  assign o = x ? b[3:0] : 4'd0;
endmodule
