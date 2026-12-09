typedef logic [7:0] b8_t;
module dut (input logic [255:0] m, output logic o);
  always_comb o = m[b8_t'{default: 1'b1}];
endmodule
