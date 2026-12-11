package pk;
  localparam W = 20;
  localparam a = W'(5);
endpackage
module top import pk::*; (output logic [19:0] o);
  assign o = a;
endmodule
