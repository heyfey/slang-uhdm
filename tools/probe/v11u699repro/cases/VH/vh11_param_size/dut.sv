module top #(parameter int N = 2) (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    struct { logic [3:0] a; logic c; } slot[N];
    logic v;
  } pkt_t;
  pkt_t pk;
  assign pk.slot[1].a = d;
  assign q = pk.slot[1].a;
endmodule
