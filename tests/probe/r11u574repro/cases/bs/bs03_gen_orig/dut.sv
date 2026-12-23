module dut #(parameter int unsigned W[2] = {8, 4}) (input logic [1:0][15:0] bus, input logic [15:0] v, output logic [1:0] o, output logic [7:0] q);
  for (genvar k = 0; k < 2; k++) begin : g
    assign o[k] = |bus[k][W[k]-1:0];
  end
endmodule
