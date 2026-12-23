package p0;
  parameter int unsigned W = 7;
endpackage
package p;
  import p0::*;
  export p0::W;
endpackage
module ch import p::*; #(parameter logic [W:0] P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module dut (output logic [7:0] o);
  ch u (.o(o));
endmodule
