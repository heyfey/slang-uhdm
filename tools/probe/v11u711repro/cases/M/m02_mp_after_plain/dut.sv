package p;
  typedef struct packed { int unsigned DAT; } bus_t;
  typedef struct packed { bus_t BUS; } cfg_t;
  localparam cfg_t CFG_DEF = '{BUS: '{DAT: 32}};
endpackage
interface bus_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  localparam int unsigned BYT = CFG.BUS.DAT/8;
  logic [BYT-1:0] ben;
  modport m(input ben);
endinterface
module child (bus_if.m sub, output logic [3:0] o);
  assign o = sub.ben[3:0];
endmodule
module pl (bus_if sub, output logic [3:0] o);
  assign o = sub.ben[3:0];
endmodule
module top (input logic [3:0] ben_i, output logic [3:0] o, o2);
  bus_if sub ();
  assign sub.ben = ben_i;
  pl a (.sub(sub), .o(o2));
  child c (.sub(sub), .o(o));
endmodule
