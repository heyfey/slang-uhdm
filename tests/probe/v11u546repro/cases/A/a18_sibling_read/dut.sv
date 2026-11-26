module dut(input clk, input [7:0] d, output [7:0] q);
  if (1) begin : g
    reg [7:0] r;
    always @(posedge clk) r <= d;
  end
  if (1) begin : h
    assign q = g.r;
  end
endmodule
