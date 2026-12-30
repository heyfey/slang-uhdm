module m(output [5:0] o);
  parameter [5:0] P = 5'h11;
endmodule
module top(output [5:0] o);
  m #(5'h3) u(o);
  defparam u.P = 5'h6;
endmodule
