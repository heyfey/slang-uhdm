localparam AWIDTH = 16;
localparam [AWIDTH:0] MAP = {AWIDTH};
module GOOD(); endmodule
module BAD(); endmodule
module top();
  parameter D = MAP;
  if (D == 17'd1) begin
    GOOD good();
  end else begin
    BAD bad();
  end
endmodule
