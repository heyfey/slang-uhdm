module dut(input logic [7:0] a, output logic [7:0] rev);
  always_comb begin
    rev = '0;
    for (int i = 0, j = 7, k = 1; i < 8; i++, j--, k++)
      rev[j] = a[i] ^ k[0];
  end
endmodule
