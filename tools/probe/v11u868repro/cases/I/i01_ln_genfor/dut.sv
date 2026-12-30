module top(output logic [3:0] y);
  localparam int N = int'($ln(8.0));
  for (genvar g = 0; g < N; g++) begin : s
    assign y[g] = 1'b1;
  end
endmodule
