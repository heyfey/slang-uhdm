typedef logic [7:0] b8_t;
module dut (output logic [11:0] o);
  always_comb o = {b8_t'{default: 1'b1}, 4'h0};
endmodule
