// task 848 grid A: kind pkg, escaped name \$10
package p;
  localparam int \$10 = 1;
endpackage
module top(input logic i, output logic o);
  assign o = i & p::\$10 [0];
endmodule
