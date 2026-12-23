module dut(input clk, input [1:0] a, input int d, output int q);
  (* keep *) int m [4];
  always_ff @(posedge clk) begin m[a] <= d; q <= m[a]; end
endmodule
