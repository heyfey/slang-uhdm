module dut(input logic [3:0] a, output logic [3:0] y);
  for (genvar k = 0; k < 4; k++) begin : g
    always_comb (* gk *) begin
      y[k] = ~a[k];
    end
  end
endmodule
