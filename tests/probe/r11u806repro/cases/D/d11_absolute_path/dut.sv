module child(output [7:0] o);
  parameter W = 32, S = W;
  assign o = S;
endmodule
module top(output [7:0] o);
  child c(.o(o));
  defparam top.c.W = 4;
endmodule
