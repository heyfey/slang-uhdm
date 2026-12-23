package p;
  parameter int A = 3;
  parameter int B = A * 2;
endpackage
package q;
  parameter int A = 5;
  parameter int B = A + p::B;
endpackage
module top (output logic [7:0] o);
  assign o = q::B;
endmodule
