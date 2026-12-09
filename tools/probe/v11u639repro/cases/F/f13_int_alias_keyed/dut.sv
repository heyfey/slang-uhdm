typedef int ti_t;
module dut (output int o);
  assign o = ti_t'{default: 1};
endmodule
