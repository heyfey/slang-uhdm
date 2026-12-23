module m (output [63:0] o);
  parameter P = 8'd1 << 2;
  assign o = P;
endmodule
module top(output [63:0] o);
  m u(.o(o));
  defparam u.P = 4'd1 << 3;
endmodule
