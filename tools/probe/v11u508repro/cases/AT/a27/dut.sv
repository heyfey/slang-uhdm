module top;
  localparam int a = 3;
  localparam int b = (a > 2) ? a + 1 : a - 1;
  localparam int c = (b > 1) ? '1 : 4;
  typedef enum logic [b+c:0] { e0, e1 } e_t;
  e_t x;
endmodule
