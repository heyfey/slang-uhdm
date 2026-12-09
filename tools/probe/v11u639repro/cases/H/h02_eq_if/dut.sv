typedef logic [7:0] b8_t;
module dut (input logic [7:0] x, output logic o);
  always_comb if (b8_t'{default: 1'b1} == x) o = 1'b1; else o = 1'b0;
endmodule
