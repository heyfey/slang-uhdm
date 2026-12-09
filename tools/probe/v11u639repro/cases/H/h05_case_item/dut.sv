typedef logic [7:0] b8_t;
module dut (input logic [7:0] x, output logic o);
  always_comb case (x) b8_t'{default: 1'b1}: o = 1'b1; default: o = 1'b0; endcase
endmodule
