// § hdrListImportPaLast782 (pair left: the header import is not shadowed, no parameter port list)
package p;
  localparam int K = 2;
endpackage
module m import p::*; (input logic [7:0] a, output logic [1:0] r);
  localparam int J = 2;
  assign r = a[K +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  m u (.a(a), .r(r));
endmodule
