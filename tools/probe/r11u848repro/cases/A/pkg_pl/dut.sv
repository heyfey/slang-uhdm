// task 848 grid A: kind pkg, escaped name \abc
package p;
  localparam int \abc = 1;
endpackage
module top(input logic i, output logic o);
  assign o = i & p::\abc [0];
endmodule
