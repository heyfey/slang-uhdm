package a21_pkg;
  parameter int N = 3;
  logic [3:0] pv [N];
  logic [3:0] pw [N*2];
  wire  [3:0] pn [N];
endpackage
module a21_pkg_var ();
  import a21_pkg::*;
  logic [3:0] o;
  assign o = pv[0] ^ pw[0];
endmodule
