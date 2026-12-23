package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct flat_t;
  typedef flat_t alias_t;
  typedef struct packed { int i; int j; int k; } flat_t;
  localparam alias_t O = '{i: 1, j: 2, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
module sub #(parameter p::cfg_t P = '0) (output int o); assign o = P.b; endmodule
module top (output int o); import p::*; sub #(.P(C)) u(.o(o)); endmodule
