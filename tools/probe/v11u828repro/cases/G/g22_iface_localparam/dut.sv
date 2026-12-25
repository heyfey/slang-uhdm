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
endpackage
interface ifc;
  import p::*;
  localparam c_t L = '{hs: H_DEF, w: 8};
  logic v;
endinterface
module top;
  ifc i ();
endmodule
