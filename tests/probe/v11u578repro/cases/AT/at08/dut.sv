module dut #(parameter int W = 4) (input logic [4*W-1:0] a, output logic [4*W-1:0] y);
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < 2; j++) begin : h
      always_comb y[(2*i+j)*W +: W] = a[(2*i+j)*W +: W];
    end
  end
endmodule
