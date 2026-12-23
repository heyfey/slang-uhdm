module dut (input int x, output int o);
  assign o = x + int'{default: 1};
endmodule
