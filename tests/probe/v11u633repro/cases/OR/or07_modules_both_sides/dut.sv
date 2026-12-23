interface mm_if;
  typedef struct packed { logic [3:0] a; logic b; } base_t;
  typedef base_t pkt_t;
endinterface
module aa_mod(mm_if p, input logic [4:0] v, output logic [3:0] o);
  typedef p.pkt_t pkt_t;
  pkt_t x;
  assign x = v;
  assign o = x.a;
endmodule
module zz_mod(mm_if p, input logic [4:0] v, output logic o);
  typedef p.pkt_t pkt_t;
  pkt_t y;
  assign y = v;
  assign o = y.b;
endmodule
module top(input logic [4:0] v, output logic [3:0] o1, output logic o2);
  mm_if i();
  aa_mod a(.p(i), .v(v), .o(o1));
  zz_mod z(.p(i), .v(v), .o(o2));
endmodule
