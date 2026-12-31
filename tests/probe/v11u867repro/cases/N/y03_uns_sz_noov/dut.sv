module top();
  parameter unsigned p = 1'b0;
  if (p == 0) begin : g
    wire w;
  end
endmodule
