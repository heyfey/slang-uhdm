module top;
  typedef enum {A0, A1, A2} k_t;
  typedef struct {k_t kind; int n;} rec_t;
  localparam rec_t LP = '{A2, 4};
endmodule
