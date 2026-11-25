module dut(input clk, input [3:0] a, input [7:0] d, output reg [7:0] q);
  (* ram_style = "block" *) reg [7:0] mem [0:15];
  always @(posedge clk) begin mem[a] <= d; q <= mem[a]; end
endmodule
