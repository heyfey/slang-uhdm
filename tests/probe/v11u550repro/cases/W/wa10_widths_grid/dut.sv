// v11u550 W/wa10_widths_grid
module dut(output logic [127:0] o [8]);
  localparam int unsigned BS = 32'hDEAD_BEEF;
  localparam bit [127:0] C1 = 1'(BS);
  localparam bit [127:0] C31 = 31'(BS);
  localparam bit [127:0] C32 = 32'(BS);
  localparam bit [127:0] C33 = 33'(BS);
  localparam bit [127:0] C63 = 63'(BS);
  localparam bit [127:0] C64 = 64'(BS);
  localparam bit [127:0] C65 = 65'(BS);
  localparam bit [127:0] C127 = 127'(BS);
  assign o[0] = C1; assign o[1] = C31; assign o[2] = C32; assign o[3] = C33;
  assign o[4] = C63; assign o[5] = C64; assign o[6] = C65; assign o[7] = C127;
endmodule
