// § patMemberReadInPlaceTs498 — residue: still NOT_EQUAL on the law binary (README, Grid)
package p;
  typedef struct packed { int DAT; int ADR; } cfg_t;
endpackage
module kid #(parameter p::cfg_t CFG = '{DAT: 8, ADR: 4})(output int o);
  localparam int W = CFG.DAT * 2;
  assign o = W;
endmodule
module top(output int o, output int q); kid k1(.o(o)); kid #(.CFG('{DAT: 3, ADR: 1})) k2(.o(q)); endmodule
