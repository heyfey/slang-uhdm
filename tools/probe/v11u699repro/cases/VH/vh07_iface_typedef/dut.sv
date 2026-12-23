interface bus_if;
  typedef struct {
    struct { logic [3:0] a; logic c; } slot[2];
    logic v;
  } pkt_t;
  pkt_t pk;
  modport mp (input pk);
endinterface
module top (input logic [3:0] d, output logic [3:0] q);
  bus_if bi();
  assign bi.pk.slot[1].a = d;
  assign q = bi.pk.slot[1].a;
endmodule
