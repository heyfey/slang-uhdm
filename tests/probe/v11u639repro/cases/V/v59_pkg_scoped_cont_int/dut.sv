package q;
  typedef int qi_t;
endpackage
module dut (output int o);
  always_comb o = q::qi_t'{default: 5};
endmodule
