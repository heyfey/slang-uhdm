package p;
  localparam int a = 128;
  localparam int b = a + 1;
  typedef enum int { e0 = b, e1 } e_t;
endpackage
module top; endmodule
