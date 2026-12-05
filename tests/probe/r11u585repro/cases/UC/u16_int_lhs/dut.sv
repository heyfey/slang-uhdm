module dut (output int o);
  assign o = $unsigned({4'h5, 4'h3});
endmodule
