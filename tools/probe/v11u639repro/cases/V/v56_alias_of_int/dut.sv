typedef int myint_t;
module dut (output int o);
  assign o = myint_t'{default: 2};
endmodule
