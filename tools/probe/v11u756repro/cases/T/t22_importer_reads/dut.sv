package cfg_pkg;
  typedef struct packed {
    integer unsigned width;
    integer unsigned depth;
    integer unsigned ways;
  } cfg_t;
  localparam cfg_t base_cfg = '{width: 8, depth: 16, ways: 2};
  localparam cfg_t ovr_cfg = '{depth: 32, default: "inv"};
  localparam cfg_t fin_cfg = '{width: (ovr_cfg.width == "inv") ? base_cfg.width : ovr_cfg.width, depth: base_cfg.depth, ways: base_cfg.ways};
endpackage
package imp_a_pkg;
  import cfg_pkg::*;
  localparam int unsigned za_lp = fin_cfg.width;
endpackage
module top;
  import imp_a_pkg::*;
  localparam int y_lp = za_lp;
endmodule
