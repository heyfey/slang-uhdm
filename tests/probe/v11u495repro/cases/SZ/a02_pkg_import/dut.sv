package a02_pkg;
  parameter int DEPTH = 4;
endpackage
module a02_pkg_import import a02_pkg::*; (input logic clk);
  logic [7:0] mem [DEPTH];
  logic [7:0] mem2 [DEPTH/2];
  wire  [1:0] nw [DEPTH];
endmodule
