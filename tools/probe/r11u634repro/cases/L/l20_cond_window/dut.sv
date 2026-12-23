module dut(input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      automatic logic t;
      t = a[i];
      if (t) x[i] = 1'b1; else x[i] = 1'b0;
    end
  end
endmodule
