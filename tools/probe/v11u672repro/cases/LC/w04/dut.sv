typedef logic [1:0] ut;
package p;
  typedef logic [1:0] t;
  typedef t t2;
  typedef logic [1:0][1:0] t3;
endpackage
module top(output logic o);
  ut [1:0][3:0] a;
  p::t2 [1:0][3:0] b;
  p::t3 [1:0][3:0] c;
  p::t [1:0] d;
  assign a = '0;
  assign b = '0;
  assign c = '0;
  assign d = '0;
  assign o = ^a ^ ^b ^ ^c ^ ^d;
endmodule
