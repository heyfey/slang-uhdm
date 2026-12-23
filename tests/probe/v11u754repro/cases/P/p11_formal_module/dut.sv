interface types_if;
  typedef logic [3:0] t_t;
endinterface
module m(types_if types);
  typedef types.t_t t_t;
  logic [3:0] a;
  function automatic logic [3:0] get(t_t x);
    return x;
  endfunction
  assign a = get(4'd3);
endmodule
module top;
  types_if ti();
  m u(ti);
endmodule
