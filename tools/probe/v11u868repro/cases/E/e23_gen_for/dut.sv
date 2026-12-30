module top(output logic [2:0] y);
  typedef enum logic [3:0] {K0 = 4'd6, K1} k_t;
  for (genvar g = 0; g < 3; g++) begin : gl
    assign y[g] = K0[g];
  end
endmodule
