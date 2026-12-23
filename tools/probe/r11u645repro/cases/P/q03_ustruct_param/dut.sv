module top;
  localparam int P = 5;
  typedef struct {int a; int d;} pair_t;
  pair_t v = '{P, 1};
endmodule
