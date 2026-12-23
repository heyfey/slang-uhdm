package p;
  parameter int PW = 3;
endpackage
module m import p::*; (output logic [1:0] q);
  if (1) begin : g
    localparam logic [PW-1:0] C = 1;
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q, r);
  m u(.q(q));
  m v(.q(r));
endmodule
