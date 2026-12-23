package p;
  typedef logic [3:0] w_t;
  typedef w_t arr_t [2];
endpackage
module top (output logic [3:0] o);
  import p::*;
  arr_t a;
  assign a[0] = 4'h1; assign a[1] = 4'h2;
  assign o = a[0] ^ a[1];
endmodule
