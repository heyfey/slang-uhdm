module dut #(parameter int N = 3, parameter int i = 7) (input logic [N-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
