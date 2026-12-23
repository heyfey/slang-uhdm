package p;
  localparam int a = 128;
  localparam int b = a + 1;
endpackage
module top;
  typedef enum bit [p::b-1:0] { e0, e1 } e_t;
  e_t x;
endmodule
