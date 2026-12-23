package p;
  typedef struct packed {logic a; logic b;} s_t;
endpackage
module top import p::*; (input s_t i, output logic o);
  assign o = i.a;
endmodule
