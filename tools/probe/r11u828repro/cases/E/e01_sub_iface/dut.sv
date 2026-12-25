package p;
  typedef struct {
    int unsigned d;
    bit          h;
  } h_t;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
  typedef struct {
    h_t          hs;
    int unsigned w;
  } c_t;
  localparam c_t C_DEF = '{hs: H_DEF, w: 8};
endpackage

interface ifc
  import p::*;
#(
  parameter c_t CFG = C_DEF
)();
  logic [CFG.w-1:0] v;
endinterface

module sub
  import p::*;
#(
  parameter c_t CFG = C_DEF
)(
  output logic o
);
  ifc #(.CFG(CFG)) m ();
  assign o = m.v[0];
endmodule

module top
  import p::*;
(
  output logic o
);
  ifc a ();
  sub #(.CFG(C_DEF)) u (.o(o));
endmodule
