interface intf;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  pkt_t d;
endinterface
module m(intf p, output logic [4:0] o);
  typedef p.pkt_t pkt_t;
  pkt_t x;
  assign x = p.d;
  assign o = x;
endmodule
module top(output logic [4:0] o0, o1);
  intf i[2]();
  m u0(.p(i[0]), .o(o0));
  m u1(.p(i[1]), .o(o1));
endmodule
