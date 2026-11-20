package a25_pkg;
  parameter int N = 3;
  parameter logic [3:0] E [3][2] = '{'{1,2},'{3,4},'{5,6}};
  parameter logic [3:0] F [N][2] = '{'{1,2},'{3,4},'{5,6}};
  parameter logic [3:0] G [2][N] = '{'{1,2,3},'{4,5,6}};
endpackage
module a25_pkg_param_lit_md ();
  import a25_pkg::*;
  logic [3:0] x;
  assign x = E[0][0] ^ F[0][0] ^ G[0][0];
endmodule
