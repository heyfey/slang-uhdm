interface intf;
  typedef logic [7:0] byte_t;
  byte_t d;
endinterface
module m(intf p, output logic [7:0] o);
  typedef p.byte_t byte_t;
  byte_t x;
  assign x = p.d;
  assign o = x;
endmodule
module top(output logic [7:0] o);
  intf i();
  m u(.p(i), .o(o));
endmodule
