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
module top #(parameter int TW = 6) (output logic o);
  pintf #(.W(TW)) i();
  m u(.p(i), .o(o));
endmodule
