module dut(input wire clk, input wire [7:0] d, output reg [7:0] q);
  if (1) begin : g
    reg [7:0] r = 8'h00;
    always @(posedge clk) begin r <= d; q <= r; end
  end
endmodule
