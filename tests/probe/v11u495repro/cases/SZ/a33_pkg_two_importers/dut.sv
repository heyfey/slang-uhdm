package a33_pkg;
  parameter int N = 3;
  localparam int M = N * 2;
endpackage
module a33_a import a33_pkg::*; ();
  logic [3:0] x [M];
endmodule
module a33_b ();
  import a33_pkg::N;
  logic [3:0] y [N];
  wire  [3:0] z [a33_pkg::M + 1];
endmodule
module a33_pkg_two_importers ();
  a33_a ua ();
  a33_b ub ();
endmodule
