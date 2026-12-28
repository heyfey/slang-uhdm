// task 848 grid A: kind pkg, escaped name \a[0]
package p;
  localparam int \a[0] = 1;
endpackage
module top(input logic i, output logic o);
  assign o = i & p::\a[0] [0];
endmodule
