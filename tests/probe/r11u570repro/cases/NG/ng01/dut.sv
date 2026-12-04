// depth-two member read in a module localparam, the parameter overridden
package p;
  typedef struct packed { int unsigned DAT; } bus_t;
  typedef struct packed { bus_t BUS; } cfg_t;
  localparam cfg_t CFG_DEF = '{BUS: '{DAT: 32}};
endpackage
module m #(parameter p::cfg_t CFG = p::CFG_DEF) (output logic [7:0] o);
  localparam int unsigned BYT = CFG.BUS.DAT / 8;
  assign o = 8'(BYT);
endmodule
module top (output logic [7:0] o);
  import p::*;
  m #(CFG_DEF) u (.o);
endmodule
