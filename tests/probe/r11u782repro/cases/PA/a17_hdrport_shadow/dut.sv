// § phantomHdrListImportTs782 (pair left: a header value parameter shadows the header import, the phantom never led)
package p;
  localparam int K = 2;
endpackage
module m import p::*; #(parameter int K = 2) (input logic [7:0] a, output logic [1:0] r);
  assign r = a[K +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  m u (.a(a), .r(r));
endmodule
