interface aa_types;
  typedef struct packed { logic [3:0] a; logic b; } base_t;
  typedef base_t pkt_t;
endinterface
interface zz_outer(aa_types t);
  typedef t.pkt_t pkt_t;
  pkt_t q;
endinterface
module top(input logic [4:0] v, output logic [3:0] o);
  aa_types t();
  zz_outer w(.t(t));
  assign w.q = v;
  assign o = w.q.a;
endmodule
