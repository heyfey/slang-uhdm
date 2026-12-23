// § phantomHdrListImportTs782 (a body localparam shadows the header import, a type parameter port list)
package p;
  localparam int K = 2;
endpackage
module m import p::*; #(parameter type T = logic) (input logic [7:0] a, output logic [1:0] r);
  localparam int K = 2;
  assign r = a[K +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  m u (.a(a), .r(r));
endmodule
