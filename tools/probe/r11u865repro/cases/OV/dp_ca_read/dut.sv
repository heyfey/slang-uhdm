module m(output [5:0] o);
  parameter [5:0] P = 5'h11;
  assign o = P;
endmodule
module top(output [5:0] o);
  m u(o);
  defparam u.P = 5'h6;
endmodule
