module dut(input clk, input [1:0] a, input [7:0] d, output logic [7:0] q);
  (* ram_style = "block" *) logic [7:0] m1 [0:3], m2 [0:3];
  always_ff @(posedge clk) begin m1[a] <= d; m2[a] <= d; q <= m1[a] ^ m2[a]; end
endmodule
