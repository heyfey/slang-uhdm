typedef logic [3:0] n4_t;
module dut (input logic [7:0] m [16], output logic [7:0] o);
  always_comb o = m[n4_t'{1'b0, 1'b1, 1'b0, 1'b1}];
endmodule
