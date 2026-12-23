package p;
  localparam int a = 4;
  localparam int b = a + 1;
  typedef enum bit [b-1:0] { e0 = 5'd1, e1 = 5'd2 } e_t;
endpackage
module top; endmodule
