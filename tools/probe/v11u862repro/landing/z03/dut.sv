package p;
  var int pi;
  var logic signed [3:0] ps;
  int qi;
endpackage
interface ifc;
  var byte ib;
  var int ia [2];
  byte jb;
endinterface
module top(input logic [3:0] a);
  var integer vi;
  var shortint vs = 16'sd3;
  var longint vl;
  integer wi;
  const var int cv = 5;
  ifc u();
  if (1) begin : g
    var int gi;
    var byte gb [3];
    int hi;
  end
  always_comb vi = a + p::qi;
endmodule
