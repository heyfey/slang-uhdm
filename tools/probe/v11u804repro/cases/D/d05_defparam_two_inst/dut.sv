module m #(parameter P = 8'd1 << 2) (output [63:0] o);
  assign o = P;
endmodule
module top(output [63:0] o1, output [63:0] o2);
  m u1(.o(o1));
  m u2(.o(o2));
  defparam u1.P = 4'd1 << 3;
endmodule
