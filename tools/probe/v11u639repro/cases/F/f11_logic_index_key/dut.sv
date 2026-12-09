typedef logic [7:0] t8_t;
module dut (output logic [7:0] o);
  assign o = t8_t'{0: 1'b1, default: 1'b0};
endmodule
