`define DEF(d,v) \
  `ifndef d \
    `define d v \
  `endif
`define VAR(_param, _var) \
  `DEF(P_``_var, _param) \
  logic [3:0] _var
module top(output logic [3:0] o);
  `VAR(DATA, a);
  assign a = 4'd3;
  assign o = a;
endmodule
