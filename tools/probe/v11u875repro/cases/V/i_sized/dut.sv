module top(input [15:0] v, input w, output [3:0] o);
  parameter [3:0] P = 4'd8;
  assign o = v[P];
endmodule
