module top(output logic [15:0] o);
  parameter real P = 2.5;
  localparam real RD = P;
  always_comb o = RD;
endmodule
