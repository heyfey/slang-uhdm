module top;
  typedef enum {A0, A1, A2} k_t;
  typedef struct {k_t kind; int n;} rec_t;
  rec_t recs[2] = '{'{A1, 1}, '{A2, 2}};
endmodule
