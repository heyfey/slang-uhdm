package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
endpackage
module sub (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a == U;
endmodule
module top (input logic [7:0] a, output logic y, output logic z);
  import p::*;
  assign z = a == U;
  sub s (.a(a), .y(y));
endmodule
