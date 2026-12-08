module dut #(parameter [3:0] A = 3) (output logic [127:0] w [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign w[i] = {A, 1'b0};
  end
endmodule
