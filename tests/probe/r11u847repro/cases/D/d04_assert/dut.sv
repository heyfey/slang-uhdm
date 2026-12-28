module top (input logic a, b, clk);
  assert property (@(posedge clk) a |-> ##[1:5] b);
endmodule
