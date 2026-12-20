interface types_if;
  typedef struct packed { logic [1:0] x; logic y; } s_t;
endinterface
interface a_if(types_if types);
  typedef types.s_t s_t;
  s_t a;
endinterface
module top;
  types_if ti();
endmodule
