interface types_if #(parameter int W = 4);
  typedef logic [W-1:0] t_t;
endinterface
interface a_if #(parameter int N = 2)(types_if types);
  typedef types.t_t t_t;
  t_t a;
  logic [N-1:0] c;
endinterface
module top;
  types_if #(8) ti();
endmodule
