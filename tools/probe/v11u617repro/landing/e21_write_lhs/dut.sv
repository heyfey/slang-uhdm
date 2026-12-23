module dut #(parameter int N = 3) (input logic [N-1:0] s, output logic [N-1:0] q);
  always_comb
    foreach (q[i]) q[i] = ~s[i];
endmodule
