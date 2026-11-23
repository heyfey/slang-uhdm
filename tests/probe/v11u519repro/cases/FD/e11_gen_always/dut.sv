module dut(input logic [7:0] a, output logic [7:0] rev);
  if (1) begin : g
    always_comb begin
      rev = '0;
      for (int i = 0, j = 7; i < 8; i++, j--)
        rev[j] = a[i];
    end
  end
endmodule
