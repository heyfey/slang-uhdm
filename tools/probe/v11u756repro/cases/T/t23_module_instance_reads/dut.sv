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
module leaf
  import cfg_pkg::*;
#(parameter cfg_t c_p = fin_cfg)
  (output logic [31:0] y);
  assign y = c_p.width;
endmodule
module top (output logic [31:0] y0, output logic [31:0] y1);
  import cfg_pkg::*;
  leaf u0 (.y(y0));
  leaf #(.c_p(base_cfg)) u1 (.y(y1));
endmodule
