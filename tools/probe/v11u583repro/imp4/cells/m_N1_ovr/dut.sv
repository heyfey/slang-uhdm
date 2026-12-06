package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { cfg_t i; int k; } outer_t;
  localparam outer_t O = '{i: '{a: 1, b: 2}, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
module sub #(parameter p::cfg_t P = '0) (output int o); assign o = P.b; endmodule
module top (output int o); import p::*; sub #(.P(C)) u(.o(o)); endmodule
