package p;
  typedef struct packed { int unsigned DAT; } bus_t;
  typedef struct packed { bus_t BUS; } cfg_t;
  localparam cfg_t CFG_DEF = '{BUS: '{DAT: 32}};
endpackage
module child #(parameter p::cfg_t CFG = p::CFG_DEF);
endmodule
module top;
  import p::*;
  child #(CFG_DEF) sub ();
endmodule
