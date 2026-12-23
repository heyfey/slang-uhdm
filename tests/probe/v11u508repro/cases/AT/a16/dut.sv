package p;
  localparam int a = 3;
  localparam int b = a + 1;
  typedef enum logic [b-1:0] { e0 = 4'd1, e1 = 4'd2, e2 = 4'd5 } e_t;
endpackage
module top; endmodule
