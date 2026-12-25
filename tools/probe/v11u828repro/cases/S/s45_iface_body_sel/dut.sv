package p;
  typedef struct {
    int unsigned d;
    bit          h;
  } h_t;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
endpackage

interface ifc
  import p::*;
#(
  parameter int unsigned W = 8
);
  localparam int unsigned X = H_DEF.d;
  logic [W-1:0] v;
endinterface

module top (
  output logic [7:0] o
);
  ifc u ();
  assign o = u.v;
endmodule
