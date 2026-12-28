// task 848 grid A: kind pkg, escaped name \int
package p;
  localparam int \int = 1;
endpackage
module top(input logic i, output logic o);
  assign o = i & p::\int [0];
endmodule
