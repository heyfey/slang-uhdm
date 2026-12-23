// § phantomHdrKeptReadsCopy782v (`#()`; the instantiating module declares K: the kept phantom, own value 3 over the package's 2)
package p;
  localparam int K = 2;
endpackage
module m import p::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int K = 3;
  assign r = a[K +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  localparam int K = 1;
  m u (.a(a), .r(r));
endmodule
