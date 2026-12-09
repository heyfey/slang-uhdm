module dut (output int o);
  always_comb begin
    o = 0;
    for (int k = 0; k < int'{default: 3}; k++) o = o + k;
  end
endmodule
