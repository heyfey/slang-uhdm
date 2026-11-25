module dut (input logic s, output logic w);
  logic x [3:-2];
  always_comb begin
    for (int i = -2; i <= 3; i++) x[i] = s;
  end
  assign w = x[-2];
endmodule
