package p;
  typedef struct packed {
    logic [3:0] d;
    logic       h;
  } h_t;
  typedef struct packed {
    logic [7:0] a;
  } b_t;
  localparam h_t H_DEF = '{d: 4'd3, h: 1'b1};
  localparam b_t B_DEF = '{a: 8'h20};
  typedef struct packed {
    h_t         hs;
    b_t         bs;
  } c_t;
  localparam c_t C_DEF = '{hs: H_DEF, bs: B_DEF};
endpackage

module top;
endmodule
