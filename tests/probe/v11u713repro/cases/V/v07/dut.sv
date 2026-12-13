typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module top (input logic [7:0] r, output logic [7:0] o);
  sh_t a [2], b [3];
  assign a[0] = r; assign a[1] = r;
  assign b[0] = r; assign b[2] = r;
  assign o = a[0] ^ b[2];
endmodule
