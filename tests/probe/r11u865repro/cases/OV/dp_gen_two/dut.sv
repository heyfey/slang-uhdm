module m(output [5:0] o);
  parameter [5:0] P = 5'h11;
endmodule
module top(output [5:0] o, output [5:0] o2);
  if (1) begin : g
    m u(o);
  end
  m u2(o2);
  defparam g.u.P = 5'h6;
endmodule
