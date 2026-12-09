interface aa_types;
  typedef struct packed { logic [3:0] a; logic b; } base_t;
  typedef base_t pkt_t;
endinterface
module child(aa_types p, input logic [4:0] v, output logic [3:0] o);
  typedef p.pkt_t my_t;
  my_t x;
  assign x = v;
  assign o = x.a;
endmodule
module top(input logic [4:0] v, output logic [3:0] o);
  aa_types i();
  child c(.p(i), .v(v), .o(o));
endmodule
