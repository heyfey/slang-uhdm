module dut(input clk, input [1:0] a, input [1:0] b, input [3:0] d, output logic [3:0] q);
  (* ram_style = "distributed" *) logic [3:0] m [4][4];
  always_ff @(posedge clk) begin m[a][b] <= d; q <= m[a][b]; end
endmodule
