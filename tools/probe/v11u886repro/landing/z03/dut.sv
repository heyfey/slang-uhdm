// landing 886 z03: stubs in named, conditional and loop generate blocks, actuals reading parameters of several types
module dut #(parameter integer W = 4, parameter signed [7:0] OFS = -8'sd3, parameter [71:0] WIDE = 72'h0123456789ABCDEF01,
             parameter USE = 1) (input clk, input [W-1:0] a, output [W-1:0] y, output [1:0] t);
  localparam integer W2 = W * 2;
  localparam signed [7:0] OFS_REG = OFS;
  localparam [71:0] WIDE_REG = WIDE;
  genvar i;
  generate
    if (USE) begin : g_use
      nodef_x X_INST (.W(W), .W2(W2), .OFS(OFS_REG), .WIDE(WIDE_REG), .CLK(clk), .A(a), .Y(y));
    end
    for (i = 0; i < 2; i = i + 1) begin : g_loop
      nodef_y Y_INST (.IDX(i), .W(W), .CLK(clk), .A(a[i]), .T(t[i]));
    end
  endgenerate
endmodule
