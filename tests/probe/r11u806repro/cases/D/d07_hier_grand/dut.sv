module child(output [7:0] o);
  parameter W = 32, S = W;
  assign o = S;
endmodule
module mid(output [7:0] o);
  child c(.o(o));
endmodule
module top(output [7:0] o);
  mid m(.o(o));
  defparam m.c.W = 4;
endmodule
