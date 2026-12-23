localparam [16:0] MAP = 16;
module GOOD(); endmodule
module top();
  parameter D = MAP;
  if (D == 17'd16) begin
  end
  GOOD good();
endmodule
