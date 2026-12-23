module top;
  typedef enum {A0, A1, A2} k_t;
  int v[2] = '{1 ? A1 : A2, 0};
endmodule
