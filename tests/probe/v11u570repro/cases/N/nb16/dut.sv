// depth-two read, single-member structs, the override a bare imported name
package cfgp;
  typedef struct packed { int unsigned WID; } lane_s;
  typedef struct packed { lane_s LANE; } top_s;
  localparam top_s DEFCFG = '{LANE: '{WID: 16}};
endpackage
module leaf #(parameter cfgp::top_s P = cfgp::DEFCFG) (output logic [7:0] o);
  localparam int unsigned BW = P.LANE.WID / 2;
  assign o = 8'(BW);
endmodule
module top (output logic [7:0] o);
  import cfgp::*;
  leaf #(DEFCFG) u (.o);
endmodule
