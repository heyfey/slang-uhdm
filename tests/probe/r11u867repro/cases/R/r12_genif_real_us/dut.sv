module top();
  parameter p = 1'b0;
  if (p == 1_2.1_2) begin : g
    wire w;
  end
endmodule
