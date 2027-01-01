module top(output logic [7:0] o, output logic [63:0] o2);
  parameter real P = 2.0;
  localparam real RD = P;
  assign o = RD;
  assign o2 = RD;
endmodule
