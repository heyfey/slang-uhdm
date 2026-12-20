interface types_if;
  typedef logic [3:0] len_t;
endinterface
interface u_if(types_if types);
  typedef types.len_t len_t;
  function automatic len_t calc(logic [7:0] n);
    len_t r;
    r = len_t'(n >> 1);
    return r;
  endfunction
endinterface
module top;
  types_if ti();
  u_if ui(ti);
endmodule
