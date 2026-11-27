// a package-parameter select indexed by a genvar
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module dut (output logic [3:0][7:0] o);
  for (genvar g = 0; g < 4; g++) begin : gl
    assign o[g] = tbl::LUT[g];
  end
endmodule
