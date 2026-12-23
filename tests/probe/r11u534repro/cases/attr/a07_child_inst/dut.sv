module child(input clk, input [3:0] a, input [7:0] d, output logic [7:0] q);
  (* ram_style = "block" *) logic [7:0] mem [0:15];
  always_ff @(posedge clk) begin mem[a] <= d; q <= mem[a]; end
endmodule
module dut(input clk, input [3:0] a, input [7:0] d, output logic [7:0] q);
  child u (.*);
endmodule
