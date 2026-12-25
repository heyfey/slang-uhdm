// § arrElemBoundReduceEnc826 abstains: a MODULE-homed array parameter;
// golden keeps the operation there (§ 680's ground); unchanged.
package r_pkg;
  parameter int unsigned InfoPageW = 3;
endpackage
module top import r_pkg::*; (output logic [2:0] o);
  parameter logic [InfoPageW-1:0] SeedInfoPageSel [2] = '{
    3'd5,
    3'd6
  };
  assign o = SeedInfoPageSel[0];
endmodule
