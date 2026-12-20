interface types_if;
  typedef logic [3:0] t_t;
endinterface
interface a_if(types_if types);
  typedef types.t_t t_t;
  t_t a;
endinterface
module m;
  types_if ti();
  a_if ai(ti);
endmodule
module top #(parameter bit EN = 0);
  if (EN) begin : g
    m u();
  end
endmodule
