module a15_sub #(parameter int P = 3, parameter int Q = 5) ();
  logic [3:0] a [P], b [Q], c [2];
  wire  [3:0] d [P], e [4];
  logic [P-1:0] f [P];
endmodule
module a15_multi_decl ();
  a15_sub u0 ();
  a15_sub #(.P(2)) u1 ();
  a15_sub #(.Q(1)) u2 ();
endmodule
