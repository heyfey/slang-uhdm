// a package-parameter select as an if condition operand-free (a bare select)
package tbl;
  parameter logic [3:0] FLG = 4'b1010;
endpackage
module dut (input logic [1:0] i, output logic o);
  always_comb begin
    if (tbl::FLG[i]) o = 1'b1;
    else o = 1'b0;
  end
endmodule
