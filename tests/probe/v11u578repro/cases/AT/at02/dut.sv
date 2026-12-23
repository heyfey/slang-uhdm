module dut #(parameter int W = 8) (input logic [4*W-1:0] a, output logic [W-1:0] y);
  for (genvar i = 0; i < 1; i++) begin : g
    always_comb y = a[(i+1)*W-1 -: W];
  end
endmodule
