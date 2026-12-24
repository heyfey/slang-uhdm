package p;
  localparam W = 4;
endpackage
class C;
  localparam A = $bits(logic [p::W-1:0]);
endclass
module test;
endmodule
