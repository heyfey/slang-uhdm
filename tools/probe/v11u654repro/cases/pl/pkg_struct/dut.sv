package p;
  typedef enum {A0, A1, A2} k_t;
  typedef struct {k_t kind; int n;} rec_t;
  rec_t r = '{A2, 4};
endpackage
module top;
  import p::*;
endmodule
