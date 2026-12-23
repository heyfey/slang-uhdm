typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub #(parameter type T = logic [7:0]) (input T [1:0] d, output T [1:0] q);
  T [1:0] x;
  assign x = d;
  assign q = x;
endmodule
module top(input logic [15:0] d, output logic [15:0] q);
  sub #(.T(s_t)) u(.d(d), .q(q));
endmodule
