interface intf;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  pkt_t d;
endinterface
module m(intf p, output logic [4:0] o);
  typedef p.pkt_t pkt_t;
  pkt_t x;
  assign x = p.d;
  intf_user k(.p(p));
  assign o = x;
endmodule
module intf_user(intf p);
  typedef p.pkt_t pkt_t;
  pkt_t y;
  assign y = p.d;
endmodule
module top(output logic [4:0] o);
  intf i();
  m u(.p(i), .o(o));
endmodule
