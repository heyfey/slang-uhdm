module dut(input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin : b
      automatic logic t;
      t = a[i];
      x[i] = t;
    end
  end
endmodule
