typedef logic [7:0] t8_t;
module dut (input logic [7:0] x, output logic [7:0] o);
  assign o = x ^ t8_t'{default: 1'b1};
endmodule
