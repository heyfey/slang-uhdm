module child(output [7:0] o);
  parameter W = 32, S = W + 1;
  assign o = S;
endmodule
module top(output [7:0] o);
  child c(.o(o));
  defparam c.W = 4;
endmodule
