typedef bit [7:0] bb_t;
module dut (output logic [7:0] o);
  always_comb o = bb_t'{default: 1'b1};
endmodule
