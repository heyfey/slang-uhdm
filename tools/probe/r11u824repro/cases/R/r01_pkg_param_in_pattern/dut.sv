package p;
  typedef struct packed {
    logic a;
    logic b;
  } hsk_t;
  typedef struct packed {
    hsk_t hsk;
    int   w;
  } cfg_t;
  localparam hsk_t HSK_DEF = '{a: 1'b1, b: 1'b0};
  localparam cfg_t CFG_DEF = '{hsk: HSK_DEF, w: 8};
endpackage

module top;
  import p::*;
  cfg_t c;
  assign c = CFG_DEF;
endmodule
