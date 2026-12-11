module dut #(parameter [1:0][7:0] P = 16'h1234) (output logic [15:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = P;
  end
endmodule
