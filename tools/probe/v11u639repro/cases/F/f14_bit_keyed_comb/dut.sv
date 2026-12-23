typedef bit [7:0] t8_t;
module dut (output logic [7:0] o);
  always_comb o = t8_t'{default: 1'b1};
endmodule
