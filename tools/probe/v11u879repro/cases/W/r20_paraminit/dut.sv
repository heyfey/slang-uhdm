module top(output logic [15:0] o);
  parameter real P = 2.0;
  localparam real RD = P;
  localparam Z = RD + 1;
endmodule
