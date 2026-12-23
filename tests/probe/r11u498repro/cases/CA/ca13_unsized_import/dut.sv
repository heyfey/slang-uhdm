package p;
  typedef struct packed { logic [3:0] pad; logic [7:0] a; } s_t;
  localparam s_t P = '{pad: 4'h9, a: 5};
endpackage
module top import p::*; (output logic [7:0] o);
  assign o = P.a;
endmodule
