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
module top
  import p::*;
(
  output logic [7:0] o
);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam c_t L = '{hs: H_DEF, w: i};
  end
  assign o = '0;
endmodule
