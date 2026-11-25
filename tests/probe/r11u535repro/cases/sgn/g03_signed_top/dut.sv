module dut #(parameter signed K = -2) (input logic signed [7:0] a, output logic signed [15:0] y);
  assign y = a + K;
endmodule
