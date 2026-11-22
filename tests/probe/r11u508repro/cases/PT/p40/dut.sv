package p;
  localparam int a = 128;
  localparam int b = a + 1;
  typedef enum logic [3:0] { e0, e1 } e_t;
  localparam int c = b + 1;
endpackage
module top; endmodule
