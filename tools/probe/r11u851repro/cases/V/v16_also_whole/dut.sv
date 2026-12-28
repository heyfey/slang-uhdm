module top(output logic [3:0] u, output logic [3:0] w);
  parameter [3:0] P = 4'b0101;
  assign u = $countones(P);
  assign w = P;
endmodule
