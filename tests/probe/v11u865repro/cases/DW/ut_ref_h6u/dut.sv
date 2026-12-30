module m(output [5:0] o);
  localparam Q = 5'h11;
  parameter P = Q;
endmodule
module top(output [5:0] o);
  m u(o);
  defparam u.P = 'h6;
endmodule
