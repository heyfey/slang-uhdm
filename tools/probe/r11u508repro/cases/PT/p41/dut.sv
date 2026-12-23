package p;
  localparam int a = 128;
  localparam int b = a + 1;
  typedef enum bit [1:0][b-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
