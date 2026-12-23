module child(output [7:0] o);
  parameter W = 32, S = W;
  assign o = S;
endmodule
module top(output [7:0] o);
  parameter P = 8'd3;
  child c(.o(o));
  defparam c.W = P;
endmodule
