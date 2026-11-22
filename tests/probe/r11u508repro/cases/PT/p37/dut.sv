package p;
  localparam int a = 128;
  localparam int b = a + 1;
  typedef enum bit [b-1:0] { e0, e1 } e_t;
endpackage
module top;
  import p::*;
  e_t x;
  localparam int c = b + 2;
endmodule
