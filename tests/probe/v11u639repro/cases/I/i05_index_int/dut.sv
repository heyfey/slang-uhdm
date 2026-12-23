module dut (input logic [7:0] m [16], output logic [7:0] o);
  always_comb o = m[int'{default: 0}];
endmodule
