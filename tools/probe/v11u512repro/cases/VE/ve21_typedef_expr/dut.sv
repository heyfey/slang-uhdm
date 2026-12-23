module top();
  typedef enum {A, B = A + 5, C, D[2]} t_t;
  t_t v = D1;
endmodule
