module dut(input clk, input a, input b, input [7:0] d, output reg [7:0] q);
  (* mem2reg *) reg [7:0] m [0:1][0:1];
  always @(posedge clk) begin m[a][b] <= d; q <= m[a][b]; end
endmodule
