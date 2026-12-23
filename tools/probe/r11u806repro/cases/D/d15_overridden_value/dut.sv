module child(output [7:0] o);
  parameter W = 32, S = W;
  assign o = S;
endmodule
module mid(output [7:0] o);
  parameter Q = 2 + 1;
  child c(.o(o));
  defparam c.W = Q;
endmodule
module top(output [7:0] o);
  mid #(.Q(7)) m(.o(o));
endmodule
