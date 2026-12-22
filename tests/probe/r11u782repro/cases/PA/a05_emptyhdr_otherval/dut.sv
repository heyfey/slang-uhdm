// § phantomHdrListImportTs782 (the shadowing localparam has another value than the package's)
package p;
  localparam int K = 2;
endpackage
module m import p::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int K = 3;
  assign r = a[K +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  m u (.a(a), .r(r));
endmodule
