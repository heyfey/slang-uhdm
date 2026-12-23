module child(output [7:0] o);
  parameter W = 32, S = W;
  assign o = S;
endmodule
module top(output [7:0] o1, o2);
  child c1(.o(o1));
  child c2(.o(o2));
  defparam c1.W = 4;
endmodule
