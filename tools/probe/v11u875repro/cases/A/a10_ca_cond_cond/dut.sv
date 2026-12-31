module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  assign o = (P == 8) ? {4{w}} : 4'd0;
endmodule
