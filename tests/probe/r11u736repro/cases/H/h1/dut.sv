package p;
  parameter int PW = 3;
endpackage
module m import p::*; (output logic [1:0] q);
  localparam logic [PW-1:0] C = 1;
  assign q = C[1:0];
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
