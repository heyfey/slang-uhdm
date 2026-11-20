package a01_pkg;
  parameter int N = 3;
  localparam int M = N + 2;
endpackage
module a01_pkg_scoped (input logic clk);
  logic [7:0] v_sc [a01_pkg::N];
  logic [7:0] v_sm [a01_pkg::M];
  wire  [3:0] w_sc [a01_pkg::N];
endmodule
