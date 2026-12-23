module top (output logic [15:0] z);
  localparam logic signed [1:0][1:0][15:0] T2 = {16'sd3, -16'sd5, 16'sd6, -16'sd7};
  localparam int K = T2[1][1];
  assign z = K;
endmodule
