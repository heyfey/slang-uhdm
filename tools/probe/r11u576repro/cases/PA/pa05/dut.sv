package p;
  typedef struct packed { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t DEF = '{A: 8, B: 4};
endpackage
module m #(parameter p::cfg_t C = '{A: 1, B: 1}) (output logic [C.A-1:0] o);
  assign o = '0;
endmodule
module top (output logic [7:0] o);
  import p::*;
  m #(DEF) u (.o(o));
endmodule
