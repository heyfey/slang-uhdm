// § arrElemBoundReduceEnc826: `8-1` folds INT:7 at `8` in the importer's
// listings; the package's own definition listing (golden: an operation,
// ours: a constant, before and after) is abstained (residue), as is the
// element read's decompile in the continuous assignment (another cause).
package r_pkg;
  parameter int unsigned InfoPageW = 3;
  parameter logic [8-1:0] SeedInfoPageSel [2] = '{
    8'd5,
    8'd6
  };
endpackage
module top import r_pkg::*; (output logic [7:0] o);
  assign o = SeedInfoPageSel[0];
endmodule
