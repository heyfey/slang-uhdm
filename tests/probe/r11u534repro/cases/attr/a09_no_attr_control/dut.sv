module dut(input clk, input [1:0] a, input [3:0] d, output logic [3:0] q);
  logic [3:0] m [4];
  always_ff @(posedge clk) begin m[a] <= d; q <= m[a]; end
endmodule
