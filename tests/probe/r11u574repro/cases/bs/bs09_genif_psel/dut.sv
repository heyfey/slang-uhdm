module dut #(parameter int unsigned W[2] = {8, 4}) (input logic [1:0][15:0] bus, input logic [15:0] v, output logic [1:0] o, output logic [7:0] q);
  if (1) begin : g
    assign q = v[W[1]-1:0];
  end
endmodule
