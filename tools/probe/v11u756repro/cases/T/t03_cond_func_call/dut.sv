package cfg_pkg;
  typedef struct packed {
    integer unsigned width;
    integer unsigned depth;
    integer unsigned ways;
  } cfg_t;
  localparam cfg_t base_cfg = '{width: 8, depth: 16, ways: 2};
  localparam cfg_t ovr_cfg = '{depth: 32, default: "inv"};
  function automatic bit is_inv(integer unsigned v);
    return v == "inv";
  endfunction
  localparam cfg_t fin_cfg = '{width: is_inv(ovr_cfg.width) ? base_cfg.width : ovr_cfg.width, depth: base_cfg.depth, ways: base_cfg.ways};
endpackage
module top;
  import cfg_pkg::*;
endmodule
