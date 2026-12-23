module top(output int a);
  if (1) begin : g
    time t;
  end
  assign a = $bits(g.t);
endmodule
