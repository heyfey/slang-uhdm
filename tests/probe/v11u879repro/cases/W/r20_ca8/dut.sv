module top(output logic [7:0] o);
  parameter real P = 2.0;
  localparam real RD = P;
  assign o = RD;
endmodule
