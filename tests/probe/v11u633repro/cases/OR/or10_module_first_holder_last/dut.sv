interface mm_types;
  typedef struct packed { logic [3:0] a; logic b; } base_t;
  typedef base_t pkt_t;
endinterface
interface zz_outer(mm_types t);
  typedef t.pkt_t pkt_t;
  pkt_t q;
endinterface
module aa_child(mm_types t, input logic [4:0] v, output logic [3:0] o);
  typedef t.pkt_t pkt_t;
  pkt_t x;
  assign x = v;
  assign o = x.a;
endmodule
module top(input logic [4:0] v, output logic [3:0] o, o2);
  mm_types t();
  zz_outer w(.t(t));
  aa_child c(.t(t), .v(v), .o(o));
  assign w.q = v;
  assign o2 = w.q.a;
endmodule
