package qp;
  typedef struct {
    struct { logic [3:0] a; logic c; } slot[2];
    logic v;
  } pkt_t;
endpackage
module top import qp::*; (input logic [3:0] d, output logic [3:0] q);
  pkt_t w;
  assign w.slot[0].a = d;
  assign q = w.slot[0].a;
endmodule
