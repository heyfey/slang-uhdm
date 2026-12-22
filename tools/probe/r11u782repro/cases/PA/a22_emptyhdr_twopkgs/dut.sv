// pass 782 grid PA: two header imports both provide K, a body localparam shadows it, an empty parameter port list
package p;
  localparam int K = 2;
endpackage
package p2;
  localparam int K = 2;
endpackage
module m import p::*, p2::*; #() (input logic [7:0] a, output logic [1:0] r);
  localparam int K = 2;
  assign r = a[K +: 2];
endmodule
module top(input logic [7:0] a, output logic [1:0] r);
  m u (.a(a), .r(r));
endmodule
