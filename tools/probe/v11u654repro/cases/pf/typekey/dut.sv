module top;
  typedef enum {A0, A1, A2} k_t;
  typedef struct {k_t kind; int n;} rec_t;
  rec_t r = '{k_t: A1, int: 3};
endmodule
