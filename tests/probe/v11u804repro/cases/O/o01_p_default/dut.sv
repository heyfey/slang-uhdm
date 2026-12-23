module m #(parameter P = 8'd1 << 2) (output [63:0] o);
  assign o = P;
endmodule
module top(output [63:0] o);
  m u(.o(o));
endmodule
