// two-dimensional select of a package parameter
package tbl;
  parameter logic [1:0][3:0][3:0] M = '{'{4'h1, 4'h2, 4'h3, 4'h4}, '{4'h5, 4'h6, 4'h7, 4'h8}};
endpackage
module dut (input logic r, input logic [1:0] c, output logic [3:0] o);
  assign o = tbl::M[r][c];
endmodule
