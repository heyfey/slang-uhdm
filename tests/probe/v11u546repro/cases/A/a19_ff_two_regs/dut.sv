module dut(input clk, input [7:0] d, output [7:0] q);
  for (genvar i = 0; i < 1; i++) begin : g
    reg [7:0] a, b = 8'h0;
    always @(posedge clk) begin a <= d; b <= a; end
    assign q = a ^ b;
  end
endmodule
