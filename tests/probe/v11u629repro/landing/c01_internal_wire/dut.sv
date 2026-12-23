module dut (output logic [7:0] o);
  localparam int unsigned W = 8;
  localparam int P = 255;
  localparam int N = -3;
  wire [7:0] t; assign t = 8'(P) - 8'd1; assign o = t;
endmodule
