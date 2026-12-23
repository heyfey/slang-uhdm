package cfg_pkg;
  typedef struct packed {
    integer unsigned width;
    integer unsigned depth;
    integer unsigned ways;
  } cfg_t;
  localparam cfg_t base_cfg = '{width: 8, depth: 16, ways: 2};
  localparam cfg_t ovr_cfg = '{depth: 32, default: "inv"};
  localparam bit enable_lp = 1'b1;
  localparam cfg_t fin_cfg = '{width: (enable_lp && (ovr_cfg.width == "inv")) ? base_cfg.width : ovr_cfg.width, depth: base_cfg.depth, ways: base_cfg.ways};
endpackage
module top;
  import cfg_pkg::*;
endmodule
