module top;
  typedef enum {A0, A1, A2} k_t;
  typedef struct {k_t kind; k_t other;} rec_t;
  rec_t r = '{default: A2};
endmodule
