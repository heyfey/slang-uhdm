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
endpackage
module sub
  import p::*;
#(parameter c_t CFG = C_DEF)(output logic o);
  assign o = CFG.hs.h;
endmodule
module top
  import p::*;
(output logic o);
  sub #(.CFG('{hs: H_DEF, w: 4})) u (.o(o));
endmodule
