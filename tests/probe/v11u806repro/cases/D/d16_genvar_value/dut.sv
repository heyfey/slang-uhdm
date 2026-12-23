module child(output [7:0] o);
  parameter W = 32, S = W;
  assign o = S;
endmodule
module top(output [7:0] o0, o1);
  for (genvar i = 0; i < 2; i++) begin : g
    child c(.o());
    defparam c.W = i + 4;
  end
  assign o0 = 8'd0;
  assign o1 = 8'd1;
endmodule
