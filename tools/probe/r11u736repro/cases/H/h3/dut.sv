package p;
  parameter int PW = 3;
endpackage
module m import p::*; (output logic [1:0] q);
  if (1) begin : g
    localparam logic [PW-1:0] C = 1;
    assign q = C[1:0];
  end
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
