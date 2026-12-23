interface intf;
  typedef logic [7:0] vec_t;
  vec_t d;
endinterface
module m(intf p, output logic [7:0] o);
  typedef p.vec_t vec_t;
  wire vec_t n;
  assign n = p.d;
  assign o = n;
endmodule
module top(output logic [7:0] o);
  intf i();
  m u(.p(i), .o(o));
endmodule
