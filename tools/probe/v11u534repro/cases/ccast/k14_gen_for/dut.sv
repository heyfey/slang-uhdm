module dut(input logic [3:0] a, output logic [3:0] y);
  for (genvar i = 0; i < 4; i++) begin : g
    assign y[i] = const'(a[i]);
  end
endmodule
