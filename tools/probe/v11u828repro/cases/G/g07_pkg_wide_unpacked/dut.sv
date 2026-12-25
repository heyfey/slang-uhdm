package p;
  typedef struct {
    logic [99:0] d;
    bit          h;
  } h_t;
  localparam int unsigned W0 = 5;
  localparam h_t H_DEF = '{d: 100'd1, h: 1'b0};
  typedef struct {
    h_t          hs;
    int unsigned w;
  } c_t;
  localparam c_t C_DEF = '{hs: H_DEF, w: 8};
endpackage
module top;
endmodule
