package qp;
  typedef struct {
    struct { logic [3:0] a; logic c; } slot[2];
    logic v;
  } pkt_t;
endpackage
module leaf (input qp::pkt_t i, output logic [3:0] q);
  assign q = i.slot[0].a;
endmodule
module top (input logic [3:0] d, output logic [3:0] q [3]);
  qp::pkt_t w;
  assign w.slot[0].a = d;
  for (genvar g = 0; g < 3; g++) begin : gl
    leaf u (.i(w), .q(q[g]));
  end
endmodule
