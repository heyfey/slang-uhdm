module m(output [5:0] o);
  parameter P = 'h11;
endmodule
module top(output [5:0] o);
  m u(o);
  defparam u.P = 5'h6;
endmodule
