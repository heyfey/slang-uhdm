module dut(input clk, input [1:0] a, input [3:0] d, output logic [3:0] q);
  typedef logic [3:0] mem_t [4];
  (* keep *) mem_t m;
  always_ff @(posedge clk) begin m[a] <= d; q <= m[a]; end
endmodule
