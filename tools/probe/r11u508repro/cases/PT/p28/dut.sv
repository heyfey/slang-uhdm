package p;
  localparam int a = 128;
  localparam int b = a + 1;
  typedef logic [b-1:0] w_t;
  typedef enum w_t { e0, e1 } e_t;
endpackage
module top; endmodule
