module GOOD(); endmodule
module top();
  localparam [16:0] MAP = {16};
  parameter D = MAP;
  if (D == 16) begin
    GOOD good();
  end
endmodule
