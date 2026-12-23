module dut #(parameter int unsigned W[2] = {8, 4}) (input logic [1:0][15:0] bus, input logic [15:0] v, output logic [1:0] o, output logic [7:0] q);
  always_comb begin q = 0; q[W[1]-1:0] = v[3:0]; end
endmodule
