package qp;
  typedef struct {
    union { logic [3:0] a; logic [1:0] c; } slot[2];
    logic v;
  } pkt_t;
endpackage
module top (input logic [3:0] d, output logic [3:0] q);
  assign q = d;
endmodule
