module sub (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    struct { logic [3:0] a; logic c; } slot[2];
    logic v;
  } pkt_t;
  pkt_t pk;
  assign pk.slot[1].a = d;
  assign q = pk.slot[1].a;
endmodule
module top (input logic [3:0] d, output logic [3:0] q [2]);
  for (genvar g = 0; g < 2; g++) begin : gi
    sub u (.d(d), .q(q[g]));
  end
endmodule
