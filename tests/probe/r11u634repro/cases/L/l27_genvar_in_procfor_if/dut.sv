module dut(input logic [1:0] a, output logic [1:0] x);
  if (1) begin : g
    logic t;
    always_comb begin
      t = 1'b0;
      for (int k = 0; k < 2; k++)
        t = t ^ a[k];
    end
    assign x[0] = t;
  end
  assign x[1] = a[1];
endmodule
