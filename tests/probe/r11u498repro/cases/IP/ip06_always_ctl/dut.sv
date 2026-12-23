package p;
  typedef struct packed { int DAT; int ADR; } cfg_t;
endpackage
module top #(parameter p::cfg_t CFG = '{DAT: 8, ADR: 4})(output int o);
  always_comb o = CFG.DAT + 1;
endmodule
