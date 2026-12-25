package p;
  typedef struct packed {
    int unsigned d;
    bit          h;
  } h_t;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
  typedef struct packed {
    bit          m;
    int unsigned a;
    int unsigned w;
  } b_t;
  localparam b_t B_DEF = '{m: 1'b0, a: 32, w: 32};
  typedef struct packed {
    h_t hs;
    b_t bs;
  } c_t;
  localparam c_t C_DEF = '{hs: H_DEF, bs: B_DEF};
endpackage

module top;
endmodule
