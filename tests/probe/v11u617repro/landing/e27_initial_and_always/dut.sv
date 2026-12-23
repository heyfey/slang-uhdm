module dut #(parameter int N = 3) (input logic [N-1:0] s, output logic o, output logic p);
  initial begin p = 1'b0; foreach (s[j]) p ^= s[j]; end
  always_comb begin o = 1'b0; foreach (s[i]) o |= s[i]; end
endmodule
