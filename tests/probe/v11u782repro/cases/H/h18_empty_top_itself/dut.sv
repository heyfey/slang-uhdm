// § phantomHdrListImportTs782 (`#()` on the top module itself)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
module top import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 3;
  assign r = a[W +: 2];
endmodule
