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
  localparam c_t C_DEF = '{hs: '{d: 1, h: 1'b0}, w: 8};
endpackage

module top
  import p::*;
#(
  parameter c_t CFG = C_DEF
)(
  output logic [CFG.w-1:0] o
);
  assign o = '0;
endmodule
