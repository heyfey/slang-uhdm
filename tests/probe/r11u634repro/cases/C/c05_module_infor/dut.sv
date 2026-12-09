module dut(input logic [1:0] a, output logic [1:0] x);
  always_comb begin
    for (int unsigned i = 0; i < 2; i++)
      x[i] = (32'(a) == i);
  end
endmodule
