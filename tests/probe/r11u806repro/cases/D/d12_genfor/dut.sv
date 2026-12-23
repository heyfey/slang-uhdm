module child(output [7:0] o);
  parameter W = 32, S = W;
  assign o = S;
endmodule
module top(output [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    child c(.o(o[i]));
  end
  defparam g[1].c.W = 4;
endmodule
