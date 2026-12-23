// § unionTaggedTs511
package p;
  typedef union tagged packed {
    logic [3:0] a;
    logic [3:0] b;
  } pu_t;
endpackage
module top(input p::pu_t i, output logic [4:0] o);
  assign o = i;
endmodule
