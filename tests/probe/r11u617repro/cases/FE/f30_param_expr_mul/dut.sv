module dut #(parameter int N = 3, parameter int M = 2) (input logic [N*M-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
