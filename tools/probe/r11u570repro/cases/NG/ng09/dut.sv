// as ng01, the struct parameter NOT overridden, packed, module
package p;
  typedef struct packed { int unsigned DAT; } bus_t;
  typedef struct packed { bus_t BUS; } cfg_t;
  localparam cfg_t CFG_DEF = '{BUS: '{DAT: 32}};
endpackage
module m #(parameter p::cfg_t CFG = p::CFG_DEF) (output logic [7:0] o);
  localparam int unsigned BYT = CFG.BUS.DAT / 8;
  logic [BYT-1:0] w;
  assign o = 8'(BYT);
endmodule
module top (output logic [7:0] o);
  m u (.o);
endmodule
