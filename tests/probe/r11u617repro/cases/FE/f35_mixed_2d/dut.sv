module dut #(parameter int N = 3) (input logic [N-1:0][3:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i, j]) o |= s[i][j];
  end
endmodule
