typedef logic [0:0] t1_t;
module dut (output logic o);
  assign o = t1_t'{default: 1'b1};
endmodule
