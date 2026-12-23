module top (output int o);
  typedef struct packed { int a; int b; } cfg_t;
  localparam cfg_t D = '{a: 1, b: 2};
  if (1) begin : g
    localparam cfg_t C2 = '{a: D.a, b: 3};
  end
  localparam cfg_t C = '{a: D.a, b: 3};
  assign o = C.b;
endmodule
