module a26_leaf #(parameter int P = 2) ();
  logic [3:0] a [P];
  wire  [3:0] w [P];
endmodule
module a26_mid #(parameter int Q = 3) ();
  a26_leaf #(.P(Q)) l ();
  logic [3:0] m [Q];
endmodule
module a26_def_view ();
  a26_mid u0 ();
  a26_mid #(.Q(5)) u1 ();
endmodule
