module dut (input logic [7:0] a, output int unsigned w);
  assign w = $bits(logic signed [7:0]) + a;
endmodule
