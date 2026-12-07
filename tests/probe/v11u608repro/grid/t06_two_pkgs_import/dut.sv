package p1;
  typedef logic [3:0] a_t;
endpackage
package p2;
  typedef logic [5:0] a_t;
endpackage
module top;
  import p1::a_t;
  a_t x;
  p2::a_t y;
  assign x = 4'h1; assign y = 6'h2;
endmodule
