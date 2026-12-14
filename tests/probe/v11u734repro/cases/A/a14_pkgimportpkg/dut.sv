package p0;
  parameter int W = 8;
endpackage
package p;
  import p0::*;
  typedef logic [W-1:0] t;
endpackage
module ch import p::*; #(parameter t P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module dut (output logic [7:0] o);
  ch u (.o(o));
endmodule
