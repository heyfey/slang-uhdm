typedef logic signed [7:0] t8_t;
module dut (output logic [7:0] o);
  assign o = t8_t'{default: 1'b1};
endmodule
