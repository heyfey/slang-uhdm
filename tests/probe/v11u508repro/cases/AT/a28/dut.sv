package p;
  localparam int a = 4;
  localparam int b = $clog2(a + 12) + a;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
