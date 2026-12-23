module a07_sub #(parameter int P = 2, parameter int Q = 3) ();
  logic [3:0] a [P][Q][2];
  logic [3:0] b [P+1][P-1];
  logic [3:0] c [2][P][0:Q-1];
  wire  [3:0] d [Q][P];
  logic [3:0] e [P*Q][4];
endmodule
module a07_multidim ();
  a07_sub u0 ();
  a07_sub #(.P(3), .Q(4)) u1 ();
endmodule
