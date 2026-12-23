// indexed by a for-loop variable in always_comb
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module dut (output logic [3:0][7:0] o);
  always_comb
    for (int k = 0; k < 4; k++) o[k] = tbl::LUT[k];
endmodule
