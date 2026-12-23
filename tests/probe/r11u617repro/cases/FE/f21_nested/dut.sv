module dut #(parameter int N = 3, parameter int M = 2) (input logic [N-1:0] s, input logic [M-1:0] t, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i])
      foreach (t[j]) o |= s[i] & t[j];
  end
endmodule
