localparam AWIDTH = 16;
localparam [AWIDTH:0] MAP = {AWIDTH};
module GOOD(); endmodule
module top();
  parameter D = MAP;
  for (genvar i = 0; i < 3; i++) begin : g
    if (D == 17'd16) begin : a
      GOOD good();
    end
  end
endmodule
