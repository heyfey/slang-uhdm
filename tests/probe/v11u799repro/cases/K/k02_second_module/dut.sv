localparam AWIDTH = 16;
localparam [AWIDTH:0] MAP = {AWIDTH};
module GOOD(); endmodule
module sub();
  parameter S = MAP;
  if (S == 17'd16) begin
    GOOD good();
  end
endmodule
module top();
  parameter D = MAP;
  sub s();
endmodule
