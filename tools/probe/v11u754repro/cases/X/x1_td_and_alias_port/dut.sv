interface types_if;
  typedef logic [3:0] t_t;
endinterface
interface a_if(types_if types, input .q(qq));
  typedef types.t_t t_t;
  t_t a;
  logic [3:0] qq;
endinterface
module top;
  types_if ti();
endmodule
