interface pintf #(parameter int W = 4);
  typedef struct packed { logic [W-1:0] a; logic b; } pkt_t;
  pkt_t d;
endinterface
module m(pintf p, output logic o);
  typedef p.pkt_t pkt_t;
  pkt_t x;
  assign x = p.d;
  assign o = x.b;
endmodule
module top(output logic o1, o2);
  pintf #(8) i();
  pintf #(16) j();
  m u1(.p(i), .o(o1));
  m u2(.p(j), .o(o2));
endmodule
