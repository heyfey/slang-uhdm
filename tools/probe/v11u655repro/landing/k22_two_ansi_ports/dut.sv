package p;
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
endpackage
module top import p::*; #(parameter cfg_t pt = '{lo: 9'h004, hi: 9'h007}) (output logic [pt.hi:0] o, input logic [pt.hi:0] i);
  assign o = i;
endmodule
