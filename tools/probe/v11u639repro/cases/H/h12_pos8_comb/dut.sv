typedef logic [7:0] b8_t;
module dut (output logic [7:0] o);
  always_comb o = b8_t'{1'b1, 1'b0, 1'b1, 1'b0, 1'b1, 1'b0, 1'b1, 1'b0};
endmodule
