typedef logic [1:0][3:0] t8_t;
module dut (output logic [7:0] o);
  assign o = t8_t'{default: 4'd3};
endmodule
