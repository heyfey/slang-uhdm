package cfg_pkg;
  typedef struct packed {
    integer unsigned width;
    integer unsigned depth;
    integer unsigned ways;
  } cfg_t;
  localparam cfg_t base_cfg = '{width: 8, depth: 16, ways: 2};
  localparam cfg_t ovr_cfg = '{depth: 32, default: "inv"};
  localparam logic [63:0] packed_lp = {(ovr_cfg.width == "inv") ? base_cfg.width : ovr_cfg.width, base_cfg.depth};
endpackage
module top;
  import cfg_pkg::*;
endmodule
