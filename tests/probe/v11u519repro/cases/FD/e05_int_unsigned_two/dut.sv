module dut(input logic [7:0] a, output logic [7:0] rev);
  always_comb begin
    rev = '0;
    for (int unsigned i = 0, j = 7; i < 8; i++, j--)
      rev[j] = a[i];
  end
endmodule
