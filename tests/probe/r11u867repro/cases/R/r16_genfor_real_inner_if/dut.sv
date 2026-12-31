module top();
  parameter p = 1'b0;
  for (genvar i = 0; i < 3; i = i + 1) begin : g
    if (p == 0.5) begin : h
      wire w;
    end
  end
endmodule
