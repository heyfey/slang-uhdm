interface types_if;
  typedef logic [3:0] t_t;
endinterface
interface a_if(types_if types);
  typedef types.t_t t_t;
  logic b;
endinterface
module top;
  types_if ti();
endmodule
