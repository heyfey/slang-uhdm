module m #(parameter P = 8'd1 << 2) (output [63:0] o);
  assign o = P;
endmodule
module mid(output [63:0] o);
  m u(.o(o));
endmodule
module top(output [63:0] o);
  mid x(.o(o));
  defparam x.u.P = 4'd1 << 3;
endmodule
