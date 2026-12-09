module dut (input int x, output int o);
  always_comb o = x + int'{default: 1};
endmodule
