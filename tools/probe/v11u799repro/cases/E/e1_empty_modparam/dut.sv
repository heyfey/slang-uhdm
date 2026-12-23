module GOOD(); endmodule
module top();
  parameter D = 16;
  if (D == 17'd16) begin
  end
  GOOD good();
endmodule
