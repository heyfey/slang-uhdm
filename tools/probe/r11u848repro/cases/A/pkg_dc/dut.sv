// task 848 grid A: kind pkg, escaped name \a::b
package p;
  localparam int \a::b = 1;
endpackage
module top(input logic i, output logic o);
  assign o = i & p::\a::b [0];
endmodule
