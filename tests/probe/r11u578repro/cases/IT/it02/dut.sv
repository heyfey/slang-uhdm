module dut #(parameter int W = 8) (input logic [4*W-1:0] a, output logic [W-1:0] y);
  logic [4*W-1:0] v;
  assign v = a;
  for (genvar i = 0; i < 1; i++) begin : g
    always_comb y = v[i*W+:W];
  end
endmodule
