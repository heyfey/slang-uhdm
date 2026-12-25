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
  for (genvar i = 0; i < 2; i++) begin : g
    localparam int unsigned X = H_DEF.d + i;
  end
  assign o = '0;
endmodule
