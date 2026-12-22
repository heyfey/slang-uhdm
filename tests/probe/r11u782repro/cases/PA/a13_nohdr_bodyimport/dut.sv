// § hdrListImportPaLast782 (pair left: a body import shadowed by a body localparam, no parameter port list)
package p;
  localparam int K = 2;
endpackage
module m (input logic [7:0] a, output logic [1:0] r);
  import p::*;
  localparam int K = 2;
  assign r = a[K +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  m u (.a(a), .r(r));
endmodule
