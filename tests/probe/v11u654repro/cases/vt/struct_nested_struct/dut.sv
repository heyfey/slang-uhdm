module top;
  typedef enum {A0, A1, A2} k_t;
  typedef struct {k_t a; int b;} in_t;
  typedef struct {in_t i; k_t c;} out_t;
  out_t o = '{'{A1, 2}, A2};
endmodule
