module top;
  typedef enum {A0, A1, A2} k_t;
  typedef struct {k_t a; k_t b; byte c;} rec_t;
  rec_t r = '{A1, A2, 8'd1};
endmodule
