// a select of a package unpacked-array parameter
package tbl;
  parameter logic [7:0] ARR [4] = '{8'h1, 8'h2, 8'h3, 8'h4};
endpackage
module dut (input logic [1:0] sel, output logic [7:0] o);
  assign o = tbl::ARR[sel];
endmodule
