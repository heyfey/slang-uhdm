module dut (input logic [7:0] a, output int unsigned w);
  always_comb w = $bits(reg [7:0]) + a;
endmodule
