typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
typedef logic [1:0] two_t;
typedef two_t [3:0] sq_t;
module top (input logic [7:0] r, output logic [7:0] o);
  sh_t a [2]; sq_t b [2];
  assign a[0] = r; assign a[1] = r;
  assign b[0] = r; assign b[1] = r;
  assign o = a[0] ^ b[1];
endmodule
