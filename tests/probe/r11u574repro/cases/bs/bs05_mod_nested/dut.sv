module dut #(parameter int unsigned W[2] = {8, 4}) (input logic [1:0][15:0] bus, input logic [15:0] v, output logic [1:0] o, output logic [7:0] q);
  assign o[0] = |bus[1][W[1]-1:0];
endmodule
