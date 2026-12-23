package cfg_pkg;
  typedef struct packed {
    integer unsigned width;
    integer unsigned depth;
    integer unsigned ways;
  } cfg_t;
  localparam cfg_t base_cfg = '{width: 8, depth: 16, ways: 2};
  localparam cfg_t ovr_cfg = '{depth: 32, default: "inv"};
  typedef struct packed {
    cfg_t inner;
    integer unsigned extra;
  } outer_t;
  localparam outer_t fin_cfg = '{inner: '{width: (ovr_cfg.width == "inv") ? base_cfg.width : ovr_cfg.width, depth: base_cfg.depth, ways: base_cfg.ways}, extra: 1};
endpackage
module top;
  import cfg_pkg::*;
endmodule
