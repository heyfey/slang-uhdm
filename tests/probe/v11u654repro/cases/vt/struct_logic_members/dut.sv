module top;
  typedef enum logic [1:0] {A0, A1, A2} k_t;
  typedef struct {k_t kind; logic [5:0] n;} rec_t;
  rec_t r = '{A2, 6'd9};
endmodule
