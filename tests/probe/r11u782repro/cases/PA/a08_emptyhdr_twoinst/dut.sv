// § phantomHdrListImportTs782 (two instances share the definition's one import copy)
package p;
  localparam int K = 2;
endpackage
module m import p::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int K = 2;
  assign r = a[K +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r, output logic [1:0] s);
  m u (.a(a), .r(r));
  m v (.a(a), .r(s));
endmodule
