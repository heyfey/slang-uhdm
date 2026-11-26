module dut(input clk, input s, input [7:0] d, output [7:0] q);
  if (1) begin : g
    reg [7:0] r = 8'h0;
    always @(posedge clk) r <= d;
    wire [7:0] w = (r + 8'd1) & 8'hf;
    assign q = w;
  end
endmodule
