module top;
  typedef enum {A0, A1, A2} k_t;
  typedef struct {int n; k_t kind;} rec_t;
  rec_t r = '{4, A2};
endmodule
