module top;
  localparam int P = 5;
  typedef struct {int a; int b;} pair_t;
  pair_t va[int] = '{10:'{P, 2}, 20:'{3, P}};
endmodule
