package p;
  parameter int PW = 3;
endpackage
module m (output logic [1:0] q);
  for (genvar k = 0; k < 2; k++) begin : g
    localparam logic [p::PW-1:0] C = k;
    assign q[k] = C[0];
  end
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
