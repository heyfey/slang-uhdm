module ch (output logic [31:0] q);
  localparam real P = 3.0;
  assign q = P;
endmodule
module top (output logic [31:0] q);
  ch u(.q(q));
endmodule
