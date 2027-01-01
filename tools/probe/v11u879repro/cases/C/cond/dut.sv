module top(output logic [63:0] o);
  parameter real P = 2.0;
  parameter real Q = 3.0;
  parameter real F = 0.5;
  parameter real B = 1.0e10;
  parameter real N = -4.0;
  parameter U = 6.0;
  parameter K = 7;
  localparam real C = P;
  assign o = (P > 1) ? P : Q;
endmodule
