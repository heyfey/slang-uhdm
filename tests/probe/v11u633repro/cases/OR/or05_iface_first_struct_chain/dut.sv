interface intf;
  typedef struct packed { logic [3:0] a; logic b; } base_t;
  typedef base_t pkt_t;
endinterface
module m(intf p, output logic [4:0] o);
  typedef p.pkt_t pkt_t;
  pkt_t x;
  assign x = 5'd3;
  assign o = x;
endmodule
module top(output logic [4:0] o);
  intf i();
  m u(.p(i), .o(o));
endmodule
