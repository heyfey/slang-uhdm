package p;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t DEF = '{A: 8, B: 4};
endpackage
interface tif #(parameter p::cfg_t C = p::DEF);
  logic [C.A-1:0] d;
endinterface
module top (input logic [7:0] i, output logic [7:0] o);
  import p::*;
  tif #(DEF) s ();
  assign s.d = i;
  assign o = s.d;
endmodule
