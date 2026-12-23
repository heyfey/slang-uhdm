interface wa_if;
  logic z;
endinterface
module m(wa_if q, xb_if p, output logic [4:0] o);
  typedef p.pkt_t pkt_t;
  pkt_t x;
  assign x = p.d;
  assign o = x ^ {4'b0, q.z};
endmodule
module top(output logic [4:0] o);
  wa_if k();
  xb_if i();
  m u(.q(k), .p(i), .o(o));
endmodule
interface xb_if;
  typedef struct packed { logic [3:0] a; logic b; } pkt_t;
  pkt_t d;
endinterface
