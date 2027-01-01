`define DEF(d,v) \
  `ifndef d \
    localparam int d = v; \
  `endif
`define FV(_var) \
  `DEF(P_``_var, 1) \
  logic [3:0] _var
module m;
  `FV(a);
endmodule
