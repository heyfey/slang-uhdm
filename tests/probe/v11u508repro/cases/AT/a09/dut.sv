package p;
  localparam int a = 4;
  localparam b = a + 1;
  localparam int c = b * 2;
  typedef enum logic [c-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
