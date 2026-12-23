module dut #(parameter int W = 8) (input logic clk, input logic [W-1:0] d, output logic [W-1:0] q [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    always_ff @(posedge clk) q[i][0+:W/2] <= d[3:0];
  end
endmodule
