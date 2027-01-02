module top(input CLK, input [2:0] SI, output reg [2:0] q);
  parameter W = 2;
  localparam D = W * 2;
  genvar i;
  for (i = 0; i < 3; i = i + 1) begin : g
    always @(posedge CLK)
      q[i] <= SI[i] ^ D[0];
  end
endmodule
