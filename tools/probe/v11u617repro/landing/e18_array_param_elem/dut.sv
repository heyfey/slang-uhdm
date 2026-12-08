
module dut #(parameter int N = 3, parameter int A [2] = '{4, 6}) (input logic clk, input logic [A[1]-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
