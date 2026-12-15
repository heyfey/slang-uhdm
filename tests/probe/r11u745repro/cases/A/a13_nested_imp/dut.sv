package p;
  parameter int PW = 3;
endpackage
module m import p::*; (output logic [1:0] q);
  for (genvar k = 0; k < 2; k++) begin : g
    if (1) begin : h
      localparam logic [PW-1:0] C = k;
    end
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
