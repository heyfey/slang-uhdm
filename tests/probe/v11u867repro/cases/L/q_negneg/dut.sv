module top(input clk);
  parameter p = 1;
  if (p == -(-1.5)) begin : g
    wire w;
  end
endmodule
