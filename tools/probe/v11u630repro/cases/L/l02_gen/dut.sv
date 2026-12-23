module dut #(parameter [3:0] A = 3) (output logic [127:0] w);
  if (1) begin : g
    assign w = {A, 1'b0};
  end
endmodule
