interface intf;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  pkt_t d;
  modport mp(input d);
endinterface
module m(intf.mp p, output logic [4:0] o);
  typedef p.pkt_t pkt_t;
  pkt_t x;
  assign x = p.d;
  assign o = x;
endmodule
module top(output logic [4:0] o);
  intf i();
  m u(.p(i), .o(o));
endmodule
