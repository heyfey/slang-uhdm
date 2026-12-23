package p;
  typedef struct packed { int unsigned DAT; } bus_t;
  localparam bus_t CFG_DEF = '{DAT: 32};
endpackage
interface bus_if #(parameter p::bus_t CFG = p::CFG_DEF);
  logic x;
endinterface
module child (bus_if sub);
endmodule
module top;
  import p::*;
  bus_if #(CFG_DEF) sub ();
  child c (.sub(sub));
endmodule
