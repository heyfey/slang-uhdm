package p;
  localparam int a = 6;
  localparam int b = int'(a + 1);
  typedef enum logic [b-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
