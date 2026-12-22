// § phantomHdrKeptReadsCopy782v (`#()`; instance v not kept, instance u kept: both phantoms read the one dropped copy)
package p;
  localparam int K = 2;
endpackage
module m import p::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int K = 3;
  assign r = a[K +: 2];
endmodule
module w(input logic [7:0] a, output logic [1:0] r);
  localparam int K = 1;
  m u (.a(a), .r(r));
endmodule
module top(input logic [7:0] a, output logic [1:0] r, output logic [1:0] s);
  m v (.a(a), .r(r));
  w x (.a(a), .r(s));
endmodule
