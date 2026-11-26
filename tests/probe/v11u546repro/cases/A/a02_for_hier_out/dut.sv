module dut(input clk, input [7:0] d, output [7:0] q, output [7:0] q2);
  for (genvar i = 0; i < 2; i++) begin : g
    reg [7:0] r = 8'h01;
    always @(posedge clk) r <= d + i;
  end
  assign q = g[0].r;
  assign q2 = g[1].r;
endmodule
