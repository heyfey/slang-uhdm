module dut #(parameter int W = 8) (input logic [4*W-1:0] a, output logic [W-1:0] y);
  logic [W-1:0] r;
  for (genvar i = 0; i < 1; i++) begin : g
    always_comb begin
      r = a[i*W+:W];
      y = r;
    end
  end
endmodule
