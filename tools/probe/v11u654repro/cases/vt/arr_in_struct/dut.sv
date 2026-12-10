module top;
  typedef enum {A0, A1, A2} k_t;
  typedef struct {k_t ks[2]; int n;} rec_t;
  rec_t r = '{'{A1, A2}, 3};
endmodule
