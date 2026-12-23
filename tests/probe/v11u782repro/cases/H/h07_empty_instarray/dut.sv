// § phantomHdrListImportTs782 (`#()`; an instance array of two)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 3;
  assign r = a[W +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r [2]);
  dm u [1:0] (.a(a), .r(r));
endmodule
