package p;
  typedef struct packed { int unsigned DAT; } bus_t;
  typedef struct packed { bus_t BUS; } cfg_t;
  localparam cfg_t CFG_DEF = '{BUS: '{DAT: 32}};
endpackage
interface bus_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  localparam int unsigned BYT = CFG.BUS.DAT/8;
  logic x;
endinterface
module child (bus_if sub);
endmodule
module top;
  import p::*;
  bus_if #(CFG_DEF) sub ();
  child c (.sub(sub));
endmodule
