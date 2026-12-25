package p;
  typedef struct {
    int unsigned d;
    bit          h;
  } h_t;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
  localparam h_t H2_DEF = '{d: 2, h: 1'b1};
endpackage
module top
  import p::*;
#(
  parameter int unsigned W = 8
)(
  output logic [W-1:0] o
);
  assign o = '0;
endmodule
module other (output logic [7:0] q);
  localparam int unsigned Y = p::H_DEF.d;
  assign q = Y;
endmodule
