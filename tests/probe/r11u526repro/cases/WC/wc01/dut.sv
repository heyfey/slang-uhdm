// package localparam: size cast of an unsized binary wildcard literal (the target shape)
package p;
  localparam W = 8;
  localparam A = (W)'('b??1?_????);
  localparam B = (W)'('b0001_1000);
endpackage
module top import p::*; (input logic [7:0] a, output logic y1, y2);
  assign y1 = a inside {A};
  assign y2 = a inside {B};
endmodule
