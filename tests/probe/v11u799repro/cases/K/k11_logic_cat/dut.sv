localparam AWIDTH = 16;
localparam logic [AWIDTH:0] MAP = {AWIDTH};
module GOOD(); endmodule
module top();
  parameter D = MAP;
  if (D == 17'd16) begin
    GOOD good();
  end
endmodule
