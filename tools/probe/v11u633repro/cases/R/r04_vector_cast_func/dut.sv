interface intf;
  typedef logic [7:0] vec_t;
  vec_t d;
endinterface
module m(intf p, input logic [3:0] s, output logic [7:0] o);
  typedef p.vec_t vec_t;
  function automatic vec_t f(logic [3:0] q);
    return vec_t'(q);
  endfunction
  assign o = f(s) ^ vec_t'(s);
endmodule
module top(input logic [3:0] s, output logic [7:0] o);
  intf i();
  m u(.p(i), .s(s), .o(o));
endmodule
