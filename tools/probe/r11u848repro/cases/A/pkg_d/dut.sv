// task 848 grid A: kind pkg, escaped name \9num
package p;
  localparam int \9num = 1;
endpackage
module top(input logic i, output logic o);
  assign o = i & p::\9num [0];
endmodule
