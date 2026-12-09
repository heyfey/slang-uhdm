interface intf;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  pkt_t d;
endinterface
module b_mod(intf p, output logic [4:0] o);
  typedef p.pkt_t one_t;
  one_t x;
  assign x = p.d;
  assign o = x;
endmodule
module a_mod(intf p, output logic [4:0] o);
  typedef p.pkt_t two_t;
  two_t y;
  assign y = p.d;
  assign o = y;
endmodule
module top(output logic [4:0] o1, o2);
  intf i();
  b_mod u1(.p(i), .o(o1));
  a_mod u2(.p(i), .o(o2));
endmodule
