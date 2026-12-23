typedef logic [7:0] t8_t;
module dut #(parameter logic P = 1'b1) (output logic [7:0] o);
  assign o = t8_t'{default: P};
endmodule
