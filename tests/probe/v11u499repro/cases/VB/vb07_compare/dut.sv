typedef enum {A, B} e_t;
module top (output bit o);
  localparam bit Z = (A == B);
  localparam e_t E = B;
  assign o = Z | (E > A);
endmodule
