module sub #(parameter int W = 4);
  typedef enum {A0, A1, A2} k_t;
  typedef struct {k_t kind; logic [W-1:0] n;} rec_t;
  rec_t r = '{A2, 1};
endmodule
module top;
  sub #(4) a();
  sub #(12) b();
endmodule
