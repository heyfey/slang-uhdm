package p;
  localparam int A [2] = '{3, 4};
  localparam int b = A[1] + 1;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
