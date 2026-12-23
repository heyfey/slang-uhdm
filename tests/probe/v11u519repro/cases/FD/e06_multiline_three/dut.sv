module dut(input logic [7:0] a, output logic [7:0] y);
  always_comb begin
    y = '0;
    for (int i = 0,
             j = 7,
             k = 2;
         i < 8; i++, j--)
      y[i] = a[j] & (k != 0);
  end
endmodule
