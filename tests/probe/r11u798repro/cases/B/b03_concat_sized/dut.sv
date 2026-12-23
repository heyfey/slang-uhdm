localparam [16:0] MAP = {16'd16};
module GOOD(); endmodule
module top();
  parameter D = MAP;
  if (D == 16) begin
    GOOD good();
  end
endmodule
