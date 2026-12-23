typedef logic [7:0] t8_t;
module dut (input logic x, output logic [7:0] o);
  assign o = t8_t'{default: x};
endmodule
