module child(output [7:0] o);
  parameter W = 32, S = W;
  assign o = S;
endmodule
module top(output [7:0] o);
  parameter P = 3;
  localparam L = P + 1;
  child c(.o(o));
  defparam c.W = P;
endmodule
