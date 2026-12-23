localparam AWIDTH = 16;
localparam [3:0] N = {4'd2};
module GOOD(); endmodule
module top();
  parameter D = N;
  if (D == 4'd2) begin : a
    GOOD good();
  end
  for (genvar i = 0; i < D; i++) begin : g
    GOOD good();
  end
endmodule
