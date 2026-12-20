interface types_if;
  typedef logic [3:0] t_t;
endinterface
interface other_if;
  typedef logic [7:0] u_t;
endinterface
interface a_if(types_if types, other_if other);
  typedef types.t_t t_t;
  typedef other.u_t u_t;
  logic [3:0] a;
  function automatic t_t get(u_t y);
    return a;
  endfunction
endinterface
module top;
  types_if ti();
  other_if oi();
endmodule
