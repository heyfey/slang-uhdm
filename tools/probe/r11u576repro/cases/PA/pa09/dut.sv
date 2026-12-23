package p;
  typedef struct packed { int unsigned A; int unsigned B; } bus_t;
  typedef struct packed { bus_t BUS; } cfg_t;
  localparam cfg_t DEF = '{BUS: '{A: 8, B: 4}};
endpackage
interface tif #(parameter p::cfg_t C = p::DEF);
  logic [C.BUS.A-1:0] d;
endinterface
module top (input logic [7:0] i, output logic [7:0] o);
  tif #(p::DEF) s ();
  assign s.d = i;
  assign o = s.d;
endmodule
