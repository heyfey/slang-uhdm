// § phantomHdrListImportTs782 (the shadowing localparam is never read)
package p;
  localparam int K = 2;
endpackage
module m import p::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int K = 2;
  assign r = a[1:0];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  m u (.a(a), .r(r));
endmodule
