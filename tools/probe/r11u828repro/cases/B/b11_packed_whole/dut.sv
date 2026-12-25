package p;
  typedef struct packed {
    int unsigned d;
    bit          h;
  } h_t;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
endpackage

module top
  import p::*;
#(
  parameter h_t W = H_DEF
)(
  output logic [W.d-1:0] o
);
  assign o = '0;
endmodule
