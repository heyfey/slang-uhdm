package p;
  typedef logic [12:0][4:0] perm_t;
  parameter perm_t D = 65'h1f79780bc735f3843;
endpackage
module top import p::*; #(parameter perm_t P = D) (output logic o);
  assign o = 1'b0;
endmodule
