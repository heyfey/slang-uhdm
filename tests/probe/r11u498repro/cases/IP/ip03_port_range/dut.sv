package p;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
endpackage
module kid #(parameter p::cfg_t Cfg = '{XLEN: 16, VLEN: 8}) (input logic a, output logic [Cfg.XLEN-1:0] b);
  assign b = {Cfg.XLEN{a}};
endmodule
module top(input logic a, output logic [15:0] b); kid k(.a(a), .b(b)); endmodule
