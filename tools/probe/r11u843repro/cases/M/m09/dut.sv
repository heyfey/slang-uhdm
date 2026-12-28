`define W 8 /* c */
module top(input [7:0] a, output [7:0] o);
  assign o = a & `W'b01100011;
endmodule
