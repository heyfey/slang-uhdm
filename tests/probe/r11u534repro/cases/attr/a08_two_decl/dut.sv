module dut(input clk, input [1:0] a, input [3:0] d, output logic [3:0] q);
  (* keep *) logic [3:0] m [4], n [4];
  always_ff @(posedge clk) begin m[a] <= d; n[a] <= m[a]; q <= n[a]; end
endmodule
