// r11u495 grid SP, cell sp03: the MATERIALIZED IMPORT copy of a package
// unpacked-array parameter sized by a package parameter (wildcard import into
// a module, the DefaultPatternInt/ibex shape) and an explicit import.
package sp03_pk;
  parameter int CNT = 2;
  parameter logic [7:0] D [CNT] = '{8'h1, 8'h2};
  parameter logic [7:0] E [CNT+1] = '{8'h1, 8'h2, 8'h3};
endpackage
module sp03_import_copy import sp03_pk::*; (input logic s, output logic [7:0] o, output logic [7:0] p);
  assign o = D[s];
  assign p = E[s];
endmodule
