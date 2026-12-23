// § phantomHdrListImportTs782 (an interface, a body localparam shadows the header import, an empty parameter port list)
package p;
  localparam int K = 2;
endpackage
interface bus_if import p::*; #() (input logic [7:0] a);
  localparam int K = 2;
  logic [1:0] r;
  assign r = a[K +: 2];
endinterface
module top(input logic [7:0] a, output logic [1:0] r);
  bus_if u (.a(a));
  assign r = u.r;
endmodule
