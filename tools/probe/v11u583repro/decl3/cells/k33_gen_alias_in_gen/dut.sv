module top (output int o);
  typedef struct packed { int a; int b; } cfg_t;
  typedef cfg_t alias_t;
  if (1) begin : g
    localparam alias_t D = '{a: 1, b: 2};
    localparam cfg_t C2 = '{a: D.a, b: 3};
  end
  localparam cfg_t C = '{a: 4, b: 3};
  assign o = C.b;
endmodule
