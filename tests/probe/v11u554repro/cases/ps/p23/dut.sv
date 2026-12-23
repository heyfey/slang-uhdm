// a package-parameter select as a case expression
package tbl;
  parameter logic [3:0][1:0] LUT = {2'd0, 2'd1, 2'd2, 2'd3};
endpackage
module dut (input logic [1:0] i, output logic [3:0] o);
  always_comb
    case (tbl::LUT[i])
      2'd0: o = 4'h1;
      2'd1: o = 4'h2;
      default: o = 4'h0;
    endcase
endmodule
