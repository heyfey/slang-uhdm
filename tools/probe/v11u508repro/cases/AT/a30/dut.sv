package p;
  typedef enum logic [1:0] { X0, X1, X2 } x_t;
  localparam x_t a = X2;
  localparam int b = a + 3;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
