interface intf;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  pkt_t d;
endinterface
interface outer(intf p);
  typedef p.pkt_t pkt_t;
  pkt_t q;
  assign q = p.d;
endinterface
module top(output logic [4:0] o);
  intf i();
  outer w(.p(i));
  assign o = w.q;
endmodule
