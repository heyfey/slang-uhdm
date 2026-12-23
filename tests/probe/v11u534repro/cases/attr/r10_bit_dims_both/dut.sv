module dut(input clk, input [1:0] a, input [7:0] d, output logic [7:0] q);
  (* keep *) bit [1:0][3:0] m [4];
  always_ff @(posedge clk) begin m[a] <= d; q <= m[a]; end
endmodule
