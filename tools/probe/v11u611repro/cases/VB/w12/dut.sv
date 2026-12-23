module dut #(parameter int W = 8) (input logic clk, input logic [W-1:0] d, output logic [W-1:0] y);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [W-1:0] m [2];
  end
  always_ff @(posedge clk) g[0].m[1][0+:W/2] <= d[3:0];
  assign y = g[0].m[1];
endmodule
