// two reads of different depth-two members, two instances, one overridden
package cfgp;
  typedef struct packed { int unsigned LEN; int unsigned WID; } lane_s;
  typedef struct packed { int unsigned NUM; lane_s LANE; } top_s;
  localparam top_s DEFCFG = '{NUM: 2, LANE: '{LEN: 4, WID: 16}};
  localparam top_s ALTCFG = '{NUM: 3, LANE: '{LEN: 5, WID: 24}};
endpackage
module leaf #(parameter cfgp::top_s P = cfgp::DEFCFG) (output logic [7:0] o);
  localparam int unsigned A = P.LANE.WID;
  localparam int unsigned B = P.LANE.LEN;
  assign o = 8'(A + B);
endmodule
module top (output logic [7:0] o1, output logic [7:0] o2);
  leaf #(.P(cfgp::ALTCFG)) u1 (.o(o1));
  leaf u2 (.o(o2));
endmodule
