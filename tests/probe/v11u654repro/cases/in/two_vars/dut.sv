module top;
  typedef enum {A0, A1, A2} k_t;
  typedef struct {k_t kind; byte n;} rec_t;
  rec_t r1 = '{A2, 1};
  rec_t r2 = '{A1, 2};
endmodule
