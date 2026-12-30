module m(output [5:0] o);
  parameter int P = 5'h11;
endmodule
module top(output [5:0] o);
  m u(o);
  defparam u.P = 5'b1x0z1;
endmodule
