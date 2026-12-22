// § hdrListImportPaLast782 (`#()`; two header packages, the second's name read and not shadowed)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
package qk;
  localparam int V = 3;
endpackage
module dm import pk::*; import qk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 3;
  assign r = a[W +: 2] ^ a[V +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  dm u (.a(a), .r(r));
endmodule
