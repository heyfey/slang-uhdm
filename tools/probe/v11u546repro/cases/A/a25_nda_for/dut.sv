module dut(input clk, input [7:0] d, output [7:0] q0, output [7:0] q1);
  for (genvar i = 0; i < 2; i++) begin : g
    reg [7:0] r;
    always @(posedge clk) r <= d ^ i;
    wire [7:0] w = r;
  end
  assign q0 = g[0].w;
  assign q1 = g[1].w;
endmodule
