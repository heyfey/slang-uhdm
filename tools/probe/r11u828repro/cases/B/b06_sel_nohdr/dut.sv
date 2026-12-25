package p;
  typedef struct {
    int unsigned d;
    bit          h;
  } h_t;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
endpackage

module top
  import p::*;
(
  output logic [7:0] o
);
  localparam int unsigned W = H_DEF.d;
  assign o = '0;
endmodule
