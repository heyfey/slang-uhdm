module m #(parameter P = 8'd1);
endmodule
module top;
  m #(.P(8'd3 << 4)) u();
endmodule
