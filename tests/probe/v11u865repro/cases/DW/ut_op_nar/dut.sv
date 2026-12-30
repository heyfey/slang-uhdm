module m(output [5:0] o);
  localparam Q = 5'h11;
  parameter P = -5'h11;
endmodule
module top(output [5:0] o);
  m u(o);
  defparam u.P = 3'd6;
endmodule
