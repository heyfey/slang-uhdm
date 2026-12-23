interface ia;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  pkt_t d;
endinterface
interface ib;
  typedef struct packed { logic [1:0] c; } pkt_t;
  pkt_t d;
endinterface
module m(ia p, ib q, output logic [6:0] o);
  typedef p.pkt_t a_t;
  typedef q.pkt_t b_t;
  a_t x; b_t y;
  assign x = p.d;
  assign y = q.d;
  assign o = {x, y};
endmodule
module top(output logic [6:0] o);
  ia i(); ib j();
  m u(.p(i), .q(j), .o(o));
endmodule
