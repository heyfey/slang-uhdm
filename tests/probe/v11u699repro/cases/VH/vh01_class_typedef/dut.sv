package cp;
  class C;
    typedef struct {
      struct { logic [3:0] a; logic c; } slot[2];
      logic v;
    } pkt_t;
    pkt_t pk;
  endclass
endpackage
module top (input logic [3:0] d, output logic [3:0] q);
  assign q = d;
endmodule
