// task 848 grid A: kind pkg, escaped name \-x
package p;
  localparam int \-x = 1;
endpackage
module top(input logic i, output logic o);
  assign o = i & p::\-x [0];
endmodule
