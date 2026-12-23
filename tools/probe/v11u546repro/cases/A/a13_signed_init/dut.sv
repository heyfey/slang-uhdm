module dut(input clk, input [7:0] d, output [7:0] q);
  if (1) begin : g
    reg signed [7:0] r = -8'sd1;
    always @(posedge clk) r <= d;
    assign q = r >>> 1;
  end
endmodule
