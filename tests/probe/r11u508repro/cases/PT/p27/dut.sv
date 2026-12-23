package p;
  localparam int a = 128;
  localparam int b = a + 1;
  localparam int c = b * 2;
  typedef enum bit [c-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
