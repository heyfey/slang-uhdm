package p;
  typedef struct packed { int unsigned DAT; } bus_t;
  typedef struct packed { bus_t BUS; } cfg_t;
endpackage
interface bus_if #(parameter p::cfg_t CFG = '{BUS: '{DAT: 8}});
  logic x;
endinterface
module top;
  localparam p::cfg_t CFG_DEF = '{BUS: '{DAT: 32}};
  bus_if #(CFG_DEF) sub ();
endmodule
