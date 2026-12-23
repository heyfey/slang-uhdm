interface types_if;
  typedef logic [3:0] t_t;
  logic z;
  modport mp(input z);
endinterface
interface a_if(types_if.mp types);
  typedef types.t_t t_t;
  t_t a;
endinterface
module top;
  types_if ti();
endmodule
