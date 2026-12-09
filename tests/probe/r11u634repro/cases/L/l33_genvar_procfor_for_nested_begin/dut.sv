module dut(input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    logic t;
    always_comb begin
      t = 1'b0;
      for (int k = 0; k < 2; k++) begin
        if (a[k]) t = ~t;
      end
    end
    assign x[i] = t;
  end
endmodule
