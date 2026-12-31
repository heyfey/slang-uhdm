module top(input [10:0] v, input w, output [1:0] o);
  parameter [3:0] P = 8;
  assign o = v[P+:2];
endmodule
