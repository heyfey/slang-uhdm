module m #(parameter P = 8'd3 << 4);
endmodule
module top;
  m #(.P(8'd5)) u();
endmodule
