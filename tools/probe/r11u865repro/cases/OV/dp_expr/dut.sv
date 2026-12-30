module m(output [5:0] o);
  parameter [5:0] P = 5'h11;
endmodule
module top(output [5:0] o);
  m u(o);
  defparam u.P = 5'h2 + 5'h4;
endmodule
