package p;
  typedef struct {
    int unsigned d;
    bit          h;
  } h_t;
  localparam int unsigned W0 = 5;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
  typedef struct {
    h_t          hs;
    int unsigned w;
  } c_t;
  localparam c_t C_DEF = '{hs: H_DEF, w: 8};
  typedef struct { c_t c; bit z; } e_t;
  localparam e_t E_DEF = '{c: C_DEF, z: 1'b1};
endpackage
module top;
endmodule
