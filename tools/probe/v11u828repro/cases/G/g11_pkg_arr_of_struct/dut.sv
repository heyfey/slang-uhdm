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
  typedef h_t ha_t [2];
  localparam ha_t A_DEF = '{H_DEF, H_DEF};
endpackage
module top;
endmodule
