module top(output logic o);
  parameter real P = 2.5;
  localparam real RD = P;
  assign o = RD > 3;
endmodule
