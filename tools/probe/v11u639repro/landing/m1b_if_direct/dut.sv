typedef logic [7:0] b8_t;
module dut (input logic [7:0] x, output logic [7:0] o);
  always_comb if (b8_t'{default: 1'b1}) o = x; else o = '0;
endmodule
