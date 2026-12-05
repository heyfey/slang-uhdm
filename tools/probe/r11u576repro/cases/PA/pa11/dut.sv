package p;
  typedef struct packed { int unsigned A; int unsigned B; } bus_t;
  typedef struct packed { bus_t BUS; } cfg_t;
  localparam cfg_t DEF = '{BUS: '{A: 8, B: 4}};
endpackage
module m #(parameter p::cfg_t C = p::DEF) (output logic [C.BUS.A-1:0] o);
  assign o = '0;
endmodule
module top (output logic [7:0] o);
  m #(p::DEF) u (.o(o));
endmodule
