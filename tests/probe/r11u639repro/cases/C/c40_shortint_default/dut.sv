module dut (output logic [15:0] o);
  always_comb o = shortint'{default: 1};
endmodule
