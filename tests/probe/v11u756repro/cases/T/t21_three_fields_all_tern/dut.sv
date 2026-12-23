package cfg_pkg;
  typedef struct packed {
    integer unsigned width;
    integer unsigned depth;
    integer unsigned ways;
  } cfg_t;
  localparam cfg_t base_cfg = '{width: 8, depth: 16, ways: 2};
  localparam cfg_t ovr_cfg = '{depth: 32, default: "inv"};
  localparam cfg_t fin_cfg = '{width: (ovr_cfg.width == "inv") ? base_cfg.width : ovr_cfg.width, depth: (ovr_cfg.depth == "inv") ? base_cfg.depth : ovr_cfg.depth, ways: (ovr_cfg.ways == "inv") ? base_cfg.ways : ovr_cfg.ways};
endpackage
module top;
  import cfg_pkg::*;
endmodule
