package p;
  typedef logic [2:0] tri_t;
endpackage
module sub #(parameter type T = logic [3:0]) (input T [1:0] d, output T [1:0] q);
  assign q = d;
endmodule
module top(input logic [5:0] d, output logic [5:0] q);
  sub #(.T(p::tri_t)) u(.d(d), .q(q));
endmodule
