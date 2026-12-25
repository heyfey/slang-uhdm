package p;
  typedef struct {
    int unsigned d;
    bit          h;
  } h_t;
  typedef struct {
    h_t          i;
    int unsigned e;
  } g_t;
  localparam g_t G_DEF = '{i: '{d: 1, h: 1'b0}, e: 2};
  typedef struct {
    g_t          gs;
    int unsigned w;
  } c_t;
  localparam c_t C_DEF = '{gs: G_DEF, w: 8};
endpackage

module top;
endmodule
