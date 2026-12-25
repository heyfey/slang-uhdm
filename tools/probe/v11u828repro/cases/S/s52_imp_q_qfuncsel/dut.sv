package p;
  typedef struct {
    int unsigned d;
    bit          h;
  } h_t;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
  localparam h_t H2_DEF = '{d: 2, h: 1'b1};
endpackage
package q;
  import p::*;
  typedef struct {
    h_t          hs;
    int unsigned w;
  } c_t;
  localparam c_t C_DEF = '{hs: H_DEF, w: 8};
  function automatic int f(); return H_DEF.d; endfunction
endpackage
module top
  import q::*;
#(
  parameter int unsigned W = 8
)(
  output logic [W-1:0] o
);
  assign o = '0;
endmodule
