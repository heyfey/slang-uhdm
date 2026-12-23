// § phantomHdrListImportTs782 (a vector parameter: the copy carries its range)
package p;
  localparam logic [3:0] K = 2;
endpackage
module m import p::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam logic [3:0] K = 2;
  assign r = a[K +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  m u (.a(a), .r(r));
endmodule
