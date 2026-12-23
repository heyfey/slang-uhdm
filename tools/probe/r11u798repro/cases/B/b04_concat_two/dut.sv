localparam [16:0] MAP = {1'b1, 4'h0};
module GOOD(); endmodule
module top();
  parameter D = MAP;
  if (D == 16) begin
    GOOD good();
  end
endmodule
