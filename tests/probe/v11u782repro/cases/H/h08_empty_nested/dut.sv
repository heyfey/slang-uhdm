// § phantomHdrKeptReadsCopy782v (nested: both definitions `#()` and shadowing; the inner phantom is the one law 643 keeps)
package pk;
  localparam int W = 2;
  localparam int Z = 1;
endpackage
module dm import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 3;
  assign r = a[W +: 2];
endmodule
module mid import pk::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int W = 1;
  dm u (.a(a), .r(r));
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  mid u (.a(a), .r(r));
endmodule
