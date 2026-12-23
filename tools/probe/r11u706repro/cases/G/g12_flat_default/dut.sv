package p;
  typedef struct packed { int unsigned DAT; int unsigned W; } cfg_t;
  localparam cfg_t CFG_DEF = '{DAT: 32, W: 8};
endpackage
interface bus_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  localparam int unsigned BYT = CFG.DAT/8;
  logic [BYT-1:0] ben;
endinterface
module child (bus_if sub, output logic [3:0] o);
  assign o = sub.ben[3:0];
endmodule
module top (input logic [3:0] ben_i, output logic [3:0] o);
  bus_if sub ();
  assign sub.ben = ben_i;
  child c (.sub(sub), .o(o));
endmodule
