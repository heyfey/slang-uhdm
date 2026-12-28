module top(output logic [3:0] u);
  parameter [3:0] P = 4'b0101;
  parameter [3:0] Q = 4'b0011;
  assign u = $countones(P) + $countones(Q);
endmodule
