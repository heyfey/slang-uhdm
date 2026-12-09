interface intf;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  typedef struct packed { logic [3:0] a; logic b; } pk2_t;
  pkt_t d;
endinterface
module m(intf p, intf q, output logic [4:0] o);
  typedef p.pkt_t pa_t;
  typedef q.pk2_t qa_t;
  pa_t x; qa_t y;
  assign x = p.d;
  assign y = q.d;
  assign o = x ^ y;
endmodule
module top(output logic [4:0] o);
  intf i(); intf j();
  m u(.p(i), .q(j), .o(o));
endmodule
