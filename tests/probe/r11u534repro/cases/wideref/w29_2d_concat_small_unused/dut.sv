package p;
  typedef logic [3:0][3:0] perm_t;
  parameter perm_t D = {16'h1e35};
endpackage
module top import p::*; #(parameter perm_t P = D) (output logic o);
  assign o = 1'b0;
endmodule
