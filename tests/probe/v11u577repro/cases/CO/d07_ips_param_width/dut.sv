module dut #(parameter int W = 4) (input logic [15:0] x, output logic [W-1:0] y [2]);
  for (genvar s = 0; s < 2; s++) begin : g
    assign y[s] = W'(x[s*W +: W]);
  end
endmodule
