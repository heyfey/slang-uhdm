package p;
  typedef struct {
    int unsigned d;
    bit          h;
  } h_t;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
endpackage

module top
  import p::*;
#(
  parameter int unsigned W = 8
)(
  output logic [W-1:0] o
);
  localparam int unsigned X = H_DEF.d;
  assign o = '0;
endmodule
