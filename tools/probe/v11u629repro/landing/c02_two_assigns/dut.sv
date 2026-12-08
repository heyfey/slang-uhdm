module dut (output logic [7:0] o, output logic [7:0] q);
  localparam int unsigned W = 8;
  localparam int P = 255;
  localparam int N = -3;
  assign o = 8'(P) - 8'd1; assign q = 8'(N) + 8'd2;
endmodule
