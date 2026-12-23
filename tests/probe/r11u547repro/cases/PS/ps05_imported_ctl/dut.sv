// pkgQualBitSelIdx: control: the parameter reached through a wildcard import
package sp;
  parameter logic [15:0][3:0] T = {4'h2, 4'h1, 4'h7, 4'h4, 4'h8, 4'hF, 4'hE, 4'h3,
                                   4'hD, 4'hA, 4'h0, 4'h9, 4'hB, 4'h6, 4'h5, 4'hC};
endpackage
module dut import sp::*; (input logic [3:0] i, output logic [3:0] o);
  assign o = T[i];
endmodule
