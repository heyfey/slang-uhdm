module top();
  parameter signed p = (4'd3);
  if (p == 0) begin : g
    wire w;
  end
endmodule
