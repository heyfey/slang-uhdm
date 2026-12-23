module dut #(parameter int N = 1, parameter int W = 8) (input logic [4*W-1:0] a, input logic [1:0] s, output logic [W-1:0] y);
  if (N < 2) begin : g
    always_comb y = a[s*W*N +: W*N];
  end
endmodule
