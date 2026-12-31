module top(input [10:0] v, input w, output o);
  parameter bit [3:0] P = 8;
  assign o = v[P];
endmodule
