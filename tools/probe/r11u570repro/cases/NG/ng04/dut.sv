// depth-two read, two members in each level
package p;
  typedef struct packed { int unsigned A; int unsigned DAT; } bus_t;
  typedef struct packed { int unsigned X; bus_t BUS; } cfg_t;
  localparam cfg_t CFG_DEF = '{X: 3, BUS: '{A: 5, DAT: 32}};
endpackage
module m #(parameter p::cfg_t CFG = p::CFG_DEF) (output logic [7:0] o);
  localparam int unsigned BYT = CFG.BUS.DAT / 8;
  assign o = 8'(BYT);
endmodule
module top (output logic [7:0] o);
  import p::*;
  m #(CFG_DEF) u (.o);
endmodule
