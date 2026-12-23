module top(output int o);
  typedef struct packed {logic [3:0] a; logic [3:0] b;} s_t;
  localparam s_t S = '{a: 5, b: 3};
  localparam int P = S.a === S.b;
  assign o = P;
endmodule
