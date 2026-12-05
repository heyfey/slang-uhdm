module dut #(parameter int W = 8) (input logic [4*W-1:0] a, output logic y);
  for (genvar i = 0; i < 1; i++) begin : g
    always_comb y = a[i*W];
  end
endmodule
