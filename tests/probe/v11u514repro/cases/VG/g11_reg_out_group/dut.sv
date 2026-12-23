module m(input clk, output reg [3:0] q, reg r);
  always @(posedge clk) begin q <= q + 1; r <= ~r; end
endmodule
