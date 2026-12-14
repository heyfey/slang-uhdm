package pk;
  typedef struct packed { logic [2:0] id; logic [1:0] resp; } wide_t;
  typedef struct packed { logic [0:0] id; logic [1:0] resp; } narrow_t;
endpackage
typedef struct packed { logic a; logic [1:0] b; } unit_t;
module ch #(parameter type T = pk::narrow_t, parameter type U = T) (input logic [4:0] a, output T o, output U p, output logic [2:0] q);
  localparam type LT = pk::narrow_t;
  typedef struct packed { logic x; logic [1:0] y; } own_t;
  if (1) begin : g
    assign o = T'(a);
    assign p = U'(a);
    assign q = LT'(a) ^ own_t'(a);
  end
endmodule
module par #(parameter int W = 3) (input logic [4:0] a, output logic [2:0] o [6], output logic [2:0] p [6], output logic [2:0] q [6]);
  typedef logic [W-1:0] loc_t;
  typedef struct packed { logic [W-2:0] hi; logic lo; } locs_t;
  ch c0 (.a(a), .o(o[0]), .p(p[0]), .q(q[0]));
  ch #(.T(pk::narrow_t)) c1 (.a(a), .o(o[1]), .p(p[1]), .q(q[1]));
  ch #(.T(unit_t)) c2 (.a(a), .o(o[2]), .p(p[2]), .q(q[2]));
  ch #(.T(loc_t)) c3 (.a(a), .o(o[3]), .p(p[3]), .q(q[3]));
  ch #(.T(locs_t)) c4 (.a(a), .o(o[4]), .p(p[4]), .q(q[4]));
  ch #(.T(pk::narrow_t), .U(logic [2:0])) c5 (.a(a), .o(o[5]), .p(p[5]), .q(q[5]));
endmodule
module top (input logic [4:0] a, output logic [2:0] o [6], output logic [2:0] p [6], output logic [2:0] q [6]);
  par u (.a(a), .o(o), .p(p), .q(q));
endmodule
