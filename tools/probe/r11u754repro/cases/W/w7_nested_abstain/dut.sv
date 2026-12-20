interface base_if;
  logic q;
endinterface
interface types_if(base_if b);
  typedef logic [3:0] t_t;
endinterface
interface a_if(types_if types);
  typedef types.t_t t_t;
  t_t a;
endinterface
module top;
  base_if bi();
  types_if ti(bi);
endmodule
