package p;
  typedef struct {
    int unsigned d;
    bit          h;
  } h_t;
  localparam int unsigned W0 = 5;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
  typedef struct { h_t a; h_t b; } c2_t;
  localparam c2_t C_DEF = '{a: H_DEF, b: H_DEF};
endpackage
module top;
endmodule
