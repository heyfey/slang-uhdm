package p;
  typedef struct packed {
    logic [3:0] d;
    logic       h;
  } h_t;
  localparam h_t H_DEF = '{d: 1, h: 1'b0};
  typedef struct packed {
    h_t         hs;
    logic [7:0] w;
  } c_t;
  localparam c_t C_DEF = '{hs: H_DEF, w: 8};
endpackage

module top;
endmodule
