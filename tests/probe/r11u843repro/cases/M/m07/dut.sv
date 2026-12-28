`define W(x) x
module top(input [7:0] a, output [7:0] o);
  assign o = a & `W(8)'b01100011;
endmodule
