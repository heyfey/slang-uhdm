module dut #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  wire [N-1:0] w = s;
  always_comb begin
    o = 1'b0;
    foreach (w[i]) o |= w[i];
  end
endmodule
