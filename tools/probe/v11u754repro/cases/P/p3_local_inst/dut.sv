interface types_if;
  typedef logic [3:0] t_t;
endinterface
interface a_if(types_if types);
  typedef types.t_t t_t;
  logic [3:0] a;
  function automatic logic [3:0] get();
    t_t x;
    x = a;
    return x;
  endfunction
endinterface
module top;
  types_if ti();
  a_if ai(ti);
endmodule
