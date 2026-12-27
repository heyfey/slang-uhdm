module top(o);
  output o;
  typedef enum bit {A, B} e_t;
  e_t o;
  assign o = A;
endmodule
