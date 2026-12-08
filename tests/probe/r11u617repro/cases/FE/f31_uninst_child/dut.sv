module dut #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
module unused_mod #(parameter int K = 2) (input logic [K-1:0] t, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (t[i]) o |= t[i];
  end
endmodule
