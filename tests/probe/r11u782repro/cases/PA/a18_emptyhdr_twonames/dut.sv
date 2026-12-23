// § phantomHdrListImportTs782 (two body localparams shadow two header-imported names, an empty parameter port list)
package p;
  localparam int K = 2;
  localparam int J = 1;
endpackage
module m import p::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int K = 2;
  localparam int J = 1;
  assign r = a[K +: 2] & a[J +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  m u (.a(a), .r(r));
endmodule
