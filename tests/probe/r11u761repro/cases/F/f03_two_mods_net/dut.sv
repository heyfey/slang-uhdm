package pk;
  typedef struct packed {
    logic a;
    logic [2:0] b;
  } s_t;
endpackage
module ma(output logic o);
  function automatic logic f(pk::s_t x);
    return x == x;
  endfunction
  assign o = 1'b0;
endmodule
module mb(output logic o);
  function automatic logic g(pk::s_t x);
    return x == x;
  endfunction
  pk::s_t v [2];
  assign v[0] = '0;
  assign v[1] = '1;
  assign o = 1'b0;
endmodule
module top(output logic o1, o2);
  ma ua(.o(o1));
  mb ub(.o(o2));
endmodule
