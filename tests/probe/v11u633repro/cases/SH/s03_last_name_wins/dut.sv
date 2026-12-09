interface intf;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  pkt_t d;
endinterface
module m1(intf p, output logic [4:0] o);
  typedef p.pkt_t one_t;
  one_t x;
  assign x = p.d;
  assign o = x;
endmodule
module m2(intf p, output logic [4:0] o);
  typedef p.pkt_t two_t;
  two_t y;
  assign y = p.d;
  assign o = y;
endmodule
module top(output logic [4:0] o1, o2);
  intf i();
  m1 u1(.p(i), .o(o1));
  m2 u2(.p(i), .o(o2));
endmodule
