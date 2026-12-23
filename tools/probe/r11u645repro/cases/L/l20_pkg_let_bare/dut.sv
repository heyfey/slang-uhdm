package p;
  let A = 1;
endpackage
module top(output logic [3:0] o);
  import p::*;
  assign o = A;
endmodule
