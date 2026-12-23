typedef logic [7:0] b8_t;
module dut (input logic [7:0] x, output logic [7:0] o);
  always_comb o = x & b8_t'{1'b1, 1'b0, 1'b1, 1'b0, 1'b1, 1'b0, 1'b1, 1'b0};
endmodule
