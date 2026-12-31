module top();
  parameter signed p = 8'hFF;
  if (p == 0) begin : g
    wire w;
  end
endmodule
