interface types_if;
  typedef logic [3:0] t_t;
endinterface
interface a_if(types_if types);
  typedef types.t_t t_t;
  logic [3:0] a;
  task automatic put(t_t x);
    a = x;
  endtask
endinterface
module top;
  types_if ti();
endmodule
