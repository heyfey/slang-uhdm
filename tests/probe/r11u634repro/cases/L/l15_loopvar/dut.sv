module dut(input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      x[i] = 1'b0;
      for (int k = 0; k < 2; k++)
        x[i] = x[i] ^ a[k];
    end
  end
endmodule
