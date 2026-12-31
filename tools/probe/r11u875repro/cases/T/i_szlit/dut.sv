module top(input [10:0] v, input w, output o);
  parameter P = 4'd8;
  assign o = v[P];
endmodule
