// § phantomHdrListImportTs782 (`#()`; the import is the first body item, not in the header)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
module dm #() (input logic [7:0] a, output logic [1:0] r);
  import pk::*;
  localparam int W = 3;
  assign r = a[W +: 2] ^ a[Z +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  dm u (.a(a), .r(r));
endmodule
