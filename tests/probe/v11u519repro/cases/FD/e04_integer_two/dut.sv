module dut(input logic [7:0] a, output logic [7:0] rev);
  always_comb begin
    rev = '0;
    for (integer i = 0, j = 7; i < 8; i = i + 1, j = j - 1)
      rev[j] = a[i];
  end
endmodule
