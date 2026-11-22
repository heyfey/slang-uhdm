package p;
  localparam int a = 128;
  localparam int x = a + 1;
  localparam int y = a + 2;
  localparam int b = (a > 4) ? x : y;
  typedef enum bit [b-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
