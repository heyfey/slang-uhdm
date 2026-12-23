// pass 782 grid PA: a program, a body localparam shadows the header import, an empty parameter port list
package p;
  localparam int K = 2;
endpackage
program pr import p::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int K = 2;
  assign r = a[K +: 2];
endprogram
module top(input logic [7:0] a, output logic [1:0] r);
  pr u (.a(a), .r(r));
endmodule
