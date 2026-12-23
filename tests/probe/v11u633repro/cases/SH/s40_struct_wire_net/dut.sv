interface intf;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  pkt_t d;
endinterface
module m(intf p, output logic [4:0] o);
  typedef p.pkt_t pkt_t;
  wire pkt_t n;
  assign n = p.d;
  assign o = n;
endmodule
module top(output logic [4:0] o);
  intf i();
  m u(.p(i), .o(o));
endmodule
