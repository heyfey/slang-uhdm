// an enum constant as the whole actual
module top(input logic a);
  typedef enum logic [1:0] {E0, E1} e_t;
  foo u1(.x(E1));
endmodule
