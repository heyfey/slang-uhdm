package p;
  parameter int PW = 3;
endpackage
module m import p::*; (output logic [1:0] q);
  if (1) begin : g
    logic [PW-1:0] w;
    assign w = '0;
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
