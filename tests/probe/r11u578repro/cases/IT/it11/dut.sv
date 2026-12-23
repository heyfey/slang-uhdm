module dut #(parameter int W = 4) (input logic clk, input logic [4*W-1:0] a, output logic [4*W-1:0] q);
  for (genvar i = 0; i < 4; i++) begin : g
    always_ff @(posedge clk) q[i*W +: W] <= a[i*W +: W];
  end
endmodule
