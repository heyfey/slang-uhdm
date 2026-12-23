package p;
  parameter int PW = 3;
endpackage
module m import p::*; (output logic [1:0] q);
  for (genvar k = 0; k < 3; k++) begin : g
    localparam logic [PW-1:0] C = k;
  end
  assign q = 2'b0;
endmodule
module top(output logic [5:0] q);
  m u0(.q(q[1:0]));
  m u1(.q(q[3:2]));
  m u2(.q(q[5:4]));
endmodule
