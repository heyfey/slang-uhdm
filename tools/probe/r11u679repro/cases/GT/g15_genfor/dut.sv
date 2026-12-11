module dut(input logic [2:0] a, b, en, output wire [2:0] y);
  for (genvar k = 0; k < 3; k++) begin : gk
    bufif1 g(y[k], a[k], b[k] & en[k]);
  end
endmodule
