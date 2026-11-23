module dut(input logic [7:0] a, output logic [7:0] y);
  always_comb begin
    y = '0;
    for (int i = 0, int j = 7, k = 3; i < 8; i++, j--)
      y[i] = a[j] | (k == 3);
  end
endmodule
